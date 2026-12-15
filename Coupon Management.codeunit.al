codeunit 99001480 "LSC Coupon Management" implements "LSC ICouponManagement"

{
    var
        POSTransPeriodicDisc: Record "LSC POS Trans. Per. Disc. Type";
        RetailSetup: Record "LSC Retail Setup";
        POSTransLineForCouponDiscTEMP: Record "LSC POS Trans. Line" temporary;
        SegmentBufferTEMP: Record "LSC Barcode Mask Segm. Buffer" temporary;
        PosFunc: Codeunit "LSC POS Functions";
        Text002: Label 'According to the Barcode Mask, element no. %1 is supposed to be %2 but Barcode Element %1 in the %3 table is %4.';
        Text007: Label 'According to the Barcode Mask, element no. %1 is %2, but the length of the segment is %3. It must be 6 characters long.';
        Text010: Label 'Barcode Element %1 is %2, but the Barcode Mask only has %3 elements.';
        Text021: Label 'Barcode Mask missing in Coupon Header %1.';
        Text022: Label 'Coupon Barcode Mask %1 not found. See Coupon Header %2.';
        CouponIsUsed: Label 'Coupon %1 %2 %3 has already been used.';
        Text046: Label 'Coupon %1 %2 %3 has already been used.';
        Text047: Label 'Coupon %1 %2 %3 does not exist.';
        Text048: Label 'Coupon %1 %2 %3 is reserved by terminal %4.';

    #region Public procedures
    procedure CheckBarcodeMask(BarcodeMask: Code[22]; CouponReference: Code[10]; CouponIssuer: Code[10]; FirstValidDate: DateFormula; LastValidDate: DateFormula; Elem1: Integer; Elem2: Integer; Elem3: Integer; Elem4: Integer; Elem5: Integer; Elem6: Integer; Elem7: Integer; Elem8: Integer) ErrorMsg: Text[1000]
    var
        CouponHeader: Record "LSC Coupon Header";
        BarcodeMaskCharacter: Record "LSC Barcode Mask Character";
        SegmentNo: Integer;
        ElementType: Integer;
        MaskPosition: Integer;
        IsHandled: Boolean;
        Text003: Label 'Barcode Character %1 is not found in the %2 table. Barcode Mask is invalid.';
        Text004: Label 'Barcode Mask Character %1 (%2) can not be used for Coupon Barcodes.';
        Text005: Label 'Price, Discount Percentage or Discount Amount';
        Text006: Label 'Any No, First Valid Date (DDMMYY), Last Valid Date (DDMMYY)';
        Text008: Label 'The length of element no. %1 (%2) is %3, but the %4 (%5) is %6 characters long.';
        Text009: Label 'Element %1 is %2, but field %3 has not been filled out.';
    begin
        ErrorMsg := '';
        CalcMask(BarcodeMask);

        SegmentNo := 0;
        SegmentBufferTEMP.Reset();
        MaskPosition := 0;

        if SegmentBufferTEMP.FindSet() then
            repeat
                SegmentNo := SegmentNo + 1;
                case SegmentNo of
                    1:
                        ElementType := Elem1;
                    2:
                        ElementType := Elem2;
                    3:
                        ElementType := Elem3;
                    4:
                        ElementType := Elem4;
                    5:
                        ElementType := Elem5;
                    6:
                        ElementType := Elem6;
                    7:
                        ElementType := Elem7;
                    8:
                        ElementType := Elem8;
                end;
                if SegmentBufferTEMP.Character = 'PREFIX' then begin
                    if ElementType <> CouponHeader."Barcode Element 1"::Prefix.AsInteger() then begin
                        CouponHeader."Barcode Element 1" := Enum::"LSC Barcode Element".FromInteger(ElementType);
                        ErrorMsg := ErrorMsg + StrSubstNo(Text002, SegmentNo, SegmentBufferTEMP.Character, CouponHeader.TableCaption, Format(CouponHeader."Barcode Element 1"));
                    end;
                end
                else begin
                    BarcodeMaskCharacter.Reset();
                    BarcodeMaskCharacter.SetRange(Character, SegmentBufferTEMP.Character);
                    if BarcodeMaskCharacter.FindFirst() then begin
                        OnCheckBarcodeMaskBeforeCheckBarcodeMaskCharacter(BarcodeMaskCharacter, SegmentNo, ElementType, CouponHeader, ErrorMsg, IsHandled);
                        if not IsHandled then
                            case BarcodeMaskCharacter."Character Type" of
                                BarcodeMaskCharacter."Character Type"::"Check Digit":
                                    if ElementType <> CouponHeader."Barcode Element 1"::"Check Digit".AsInteger() then begin
                                        CouponHeader."Barcode Element 1" := Enum::"LSC Barcode Element".FromInteger(ElementType);
                                        ErrorMsg := ErrorMsg + StrSubstNo(Text002, SegmentNo, Format(BarcodeMaskCharacter."Character Type"), CouponHeader.TableCaption, Format(CouponHeader."Barcode Element 1"));
                                    end;
                                BarcodeMaskCharacter."Character Type"::"Coupon Reference":
                                    if ElementType <> CouponHeader."Barcode Element 1"::"Coupon Reference No.".AsInteger() then begin
                                        CouponHeader."Barcode Element 1" := Enum::"LSC Barcode Element".FromInteger(ElementType);
                                        ErrorMsg := ErrorMsg + StrSubstNo(Text002, SegmentNo, Format(BarcodeMaskCharacter."Character Type"), CouponHeader.TableCaption, Format(CouponHeader."Barcode Element 1"));
                                    end else
                                        if StrLen(DelChr(CouponReference, '<>', ' ')) > SegmentBufferTEMP.Length then begin  //Segment Length then
                                            CouponHeader."Barcode Element 8" := Enum::"LSC Barcode Element".FromInteger(ElementType);
                                            ErrorMsg := ErrorMsg + StrSubstNo(Text008, SegmentNo, CouponHeader."Barcode Element 8", SegmentBufferTEMP.Length, CouponHeader.FieldCaption("Coupon Reference No."), DelChr(CouponReference, '<>', ' '),
                                              StrLen(DelChr(CouponReference, '<>', ' ')));
                                        end;
                                BarcodeMaskCharacter."Character Type"::"Any No.":
                                    if not (Enum::"LSC Barcode Element".FromInteger(ElementType) in [CouponHeader."Barcode Element 1"::"First Valid Date (DDMMYY)", CouponHeader."Barcode Element 1"::"Last Valid Date (DDMMYY)", CouponHeader."Barcode Element 1"::"Any Number"])
                                    then begin
                                        CouponHeader."Barcode Element 1" := Enum::"LSC Barcode Element".FromInteger(ElementType);
                                        ErrorMsg := ErrorMsg + StrSubstNo(Text002, SegmentNo, Text006, CouponHeader.TableCaption, Format(CouponHeader."Barcode Element 1"));
                                    end else
                                        if Enum::"LSC Barcode Element".FromInteger(ElementType) in [CouponHeader."Barcode Element 1"::"First Valid Date (DDMMYY)", CouponHeader."Barcode Element 1"::"Last Valid Date (DDMMYY)"] then begin
                                            CouponHeader."Barcode Element 8" := Enum::"LSC Barcode Element".FromInteger(ElementType);
                                            if SegmentBufferTEMP.Length <> 6 then  //SegmentBufferTEMP.Amount is the Length of the segment
                                                ErrorMsg := ErrorMsg + StrSubstNo(Text007, SegmentNo, Format(CouponHeader."Barcode Element 8"), SegmentBufferTEMP.Length);
                                            if CouponHeader."Barcode Element 8" = CouponHeader."Barcode Element 8"::"First Valid Date (DDMMYY)" then
                                                if Format(FirstValidDate) = '' then
                                                    ErrorMsg := ErrorMsg + StrSubstNo(Text009, SegmentNo, Format(CouponHeader."Barcode Element 8"), CouponHeader.FieldCaption("First Valid Date Formula"));
                                            if CouponHeader."Barcode Element 8" = CouponHeader."Barcode Element 8"::"Last Valid Date (DDMMYY)" then
                                                if Format(LastValidDate) = '' then
                                                    ErrorMsg := ErrorMsg + StrSubstNo(Text009, SegmentNo, Format(CouponHeader."Barcode Element 8"), CouponHeader.FieldCaption("Last Valid Date Formula"));
                                        end;
                                BarcodeMaskCharacter."Character Type"::Price:
                                    if not (Enum::"LSC Barcode Element".FromInteger(ElementType) in [CouponHeader."Barcode Element 1"::"Discount %", CouponHeader."Barcode Element 1"::"Discount Amount"]) then begin
                                        CouponHeader."Barcode Element 1" := Enum::"LSC Barcode Element".FromInteger(ElementType);
                                        ErrorMsg := ErrorMsg + StrSubstNo(Text002, SegmentNo, Text005, CouponHeader.TableCaption, Format(CouponHeader."Barcode Element 1"));
                                    end;
                                BarcodeMaskCharacter."Character Type"::"Number Series":
                                    if ElementType <> CouponHeader."Barcode Element 1"::"Number Series".AsInteger() then begin
                                        CouponHeader."Barcode Element 1" := Enum::"LSC Barcode Element".FromInteger(ElementType);
                                        ErrorMsg := ErrorMsg + StrSubstNo(Text002, SegmentNo, Format(BarcodeMaskCharacter."Character Type"), CouponHeader.TableCaption, Format(CouponHeader."Barcode Element 1"));
                                    end;
                                BarcodeMaskCharacter."Character Type"::"Serial No.":
                                    if ElementType <> CouponHeader."Barcode Element 1"::"Sequence No.".AsInteger() then begin
                                        CouponHeader."Barcode Element 1" := Enum::"LSC Barcode Element".FromInteger(ElementType);
                                        ErrorMsg := ErrorMsg + StrSubstNo(Text002, SegmentNo, Format(BarcodeMaskCharacter."Character Type"), CouponHeader.TableCaption, Format(CouponHeader."Barcode Element 1"));
                                    end;
                                BarcodeMaskCharacter."Character Type"::"EAN License No.":
                                    if ElementType <> CouponHeader."Barcode Element 1"::"Coupon Issuer".AsInteger() then begin
                                        CouponHeader."Barcode Element 1" := Enum::"LSC Barcode Element".FromInteger(ElementType);
                                        ErrorMsg := ErrorMsg + StrSubstNo(Text002, SegmentNo, Format(BarcodeMaskCharacter."Character Type"), CouponHeader.TableCaption, Format(CouponHeader."Barcode Element 1"));
                                    end;
                                else
                                    ErrorMsg := StrSubstNo(Text004, SegmentBufferTEMP.Character, Format(BarcodeMaskCharacter."Character Type"));
                            end
                    end else
                        ErrorMsg := StrSubstNo(Text003, SegmentBufferTEMP.Character, BarcodeMaskCharacter.TableCaption);
                end;
            until SegmentBufferTEMP.Next() = 0;

        if (SegmentNo < 8) and (ErrorMsg = '') then begin
            if (SegmentNo = 0) and (Elem1 > 0) then begin
                CouponHeader."Barcode Element 1" := Enum::"LSC Barcode Element".FromInteger(Elem1);
                ErrorMsg := StrSubstNo(Text010, 1, CouponHeader."Barcode Element 1", 0);
            end;
            if (SegmentNo = 1) and (Elem2 > 0) then begin
                CouponHeader."Barcode Element 2" := Enum::"LSC Barcode Element".FromInteger(Elem2);
                ErrorMsg := StrSubstNo(Text010, 2, CouponHeader."Barcode Element 2", 1);
            end;
            if (SegmentNo = 2) and (Elem3 > 0) then begin
                CouponHeader."Barcode Element 3" := Enum::"LSC Barcode Element".FromInteger(Elem3);
                ErrorMsg := StrSubstNo(Text010, 3, CouponHeader."Barcode Element 3", 2);
            end;
            if (SegmentNo = 3) and (Elem4 > 0) then begin
                CouponHeader."Barcode Element 4" := Enum::"LSC Barcode Element".FromInteger(Elem4);
                ErrorMsg := StrSubstNo(Text010, 4, CouponHeader."Barcode Element 4", 3);
            end;
            if (SegmentNo = 4) and (Elem5 > 0) then begin
                CouponHeader."Barcode Element 5" := Enum::"LSC Barcode Element".FromInteger(Elem5);
                ErrorMsg := StrSubstNo(Text010, 5, CouponHeader."Barcode Element 5", 4);
            end;
            if (SegmentNo = 5) and (Elem6 > 0) then begin
                CouponHeader."Barcode Element 6" := Enum::"LSC Barcode Element".FromInteger(Elem6);
                ErrorMsg := StrSubstNo(Text010, 6, CouponHeader."Barcode Element 6", 5);
            end;
            if (SegmentNo = 6) and (Elem7 > 0) then begin
                CouponHeader."Barcode Element 7" := Enum::"LSC Barcode Element".FromInteger(Elem7);
                ErrorMsg := StrSubstNo(Text010, 7, CouponHeader."Barcode Element 7", 6);
            end;
            if (SegmentNo = 7) and (Elem8 > 0) then begin
                CouponHeader."Barcode Element 8" := Enum::"LSC Barcode Element".FromInteger(Elem8);
                ErrorMsg := StrSubstNo(Text010, 8, CouponHeader."Barcode Element 8", 7);
            end;
        end;
    end;

    procedure ApplyCouponsToTransaction(POSTransaction: Record "LSC POS Transaction"; CalledFromTotalPressed: Boolean; CollectingOrder: Boolean)
    var
        CouponUsePOSTransLine: Record "LSC POS Trans. Line";
        ItemPOSTransLine: Record "LSC POS Trans. Line";
        POSTransLine2: Record "LSC POS Trans. Line";
        CouponHeader: Record "LSC Coupon Header";
        POSTransPeriodicDiscLocal: Record "LSC POS Trans. Per. Disc. Type";
        OfferPOSCalc: Record "LSC Offer Pos Calculation";
        POSTransPerDisc: Record "LSC POS Trans. Per. Disc. Type";
        DT: Record "LSC POS Trans. Per. Disc. Type";
        Splitline: Record "LSC POS Trans. Line";
        PosTerminal: Record "LSC POS Terminal";
        CouponHeaderTEMP: Record "LSC Coupon Header" temporary;
        CouponHeader2TEMP: Record "LSC Coupon Header" temporary;
        CouponHeaderAffects: Enum "LSC Coupon Header Affects";
        SelectedItemLinesTEMP: Record "LSC Cash Declaration" temporary;
        PosTransLineTemp1: Record "LSC POS Trans. Line" temporary;
        CustomerOrderSesssion: Codeunit "LSC Customer Order Session";
        POSOfferExtUtility: Codeunit "LSC POS Offer Ext. Utility";
        POSFunctions: Codeunit "LSC POS Functions";
        POSPriceUtil: Codeunit "LSC POS Price Utility";
        POSSESSION: Codeunit "LSC POS Session";
        PosTransFunc: Codeunit "LSC POS Transaction Functions";
        QtyInTransaction: Decimal;
        QtyToUse: Decimal;
        AppliedToNoOfItems: Decimal;
        QtyAlreadyApplied: Decimal;
        TryToApplyToThisItemLine: Decimal;
        QtyUsedForCouponLine: Decimal;
        TransactionTotalAmount: Decimal;
        lPrice: Decimal;
        lQty: Decimal;
        DiscountAmountThisLine: Decimal;
        LineAmountWithoutDiscounts: Decimal;
        LastPOSTransPerDiscLine, CouponPOSTransLine, ParentLineNo : Integer;
        PerDiscType: Option "' ",Multibuy,"Mix&Match","Disc. Offer","Item Point'";
        AboveOrBelowMinimum, TriggerCouponExists, CalcCoupon, StopOK, IsHandled, IsCustomerOrderEdit : Boolean;
    begin
        OnBeforeApplyCouponsToTransaction(POSTransaction, CalledFromTotalPressed, CollectingOrder, IsHandled);
        if IsHandled then
            exit;

        IsCustomerOrderEdit := CustomerOrderSesssion.IsCustomerOrderEdit();
        POSTransPeriodicDisc.Reset();
        POSTransPeriodicDisc.SetRange("Receipt No.", POSTransaction."Receipt No.");
        POSTransPeriodicDisc.SetRange(DiscType, POSTransPeriodicDisc.DiscType::Coupon);
        PosFunc.PosTransDiscSetTableFilter(1, POSTransPeriodicDisc);
        if not PosFunc.PosTransDiscIsEmptyRec(1) then begin
            if PosFunc.PosTransDiscFindSetRec(1, POSTransPeriodicDisc) then
                repeat
                    OnBeforeUpdatePOSTransLineInApplyCouponsToTransaction(POSTransaction, POSTransPeriodicDisc, CollectingOrder, IsHandled);
                    if not IsHandled then begin
                        if POSTransLine2.Get(POSTransaction."Receipt No.", POSTransPeriodicDisc."Line No.") then begin
                            if not ((POSTransLine2."Exchange Line") or (POSTransaction."Sale Is Exchange Sale" and (POSTransLine2."Line No." <> POSTransLine2."Parent Line"))) then begin
                                if not CollectingOrder then
                                    PosFunc.PosTransDiscDeleteRec(POSTransPeriodicDisc);

                                POSTransLine2."Line Disc. %" := POSTransLine2."Line Disc. %" - POSTransPeriodicDisc."Discount %";
                                POSTransLine2."Discount %" := POSTransLine2."Discount %" - POSTransPeriodicDisc."Discount %";
                                POSTransLine2."Discount Amount" := POSTransLine2."Discount Amount" - POSTransPeriodicDisc."Discount Amount";
                                POSTransLine2.CalcPrices();
                                POSTransLine2.Modify();
                            end;
                        end else
                            if not CollectingOrder then
                                PosFunc.PosTransDiscDeleteRec(POSTransPeriodicDisc);
                    end;
                until PosFunc.PosTransDiscNextRec(1, 1, POSTransPeriodicDisc) = 0;
            POSOfferExtUtility.ReCalcOfferSeq(POSTransaction, POSTransPeriodicDisc.DiscType::Coupon);
        end;

        OnApplyCouponsToTransactionGetPOSSESSION(POSSESSION);

        SelectedItemLinesTEMP.Reset();
        SelectedItemLinesTEMP.DeleteAll();
        CouponHeader2TEMP.Reset();
        CouponHeader2TEMP.DeleteAll();

        CouponUsePOSTransLine.Reset();
        CouponUsePOSTransLine.SetRange("Receipt No.", POSTransaction."Receipt No.");
        if IsCustomerOrderEdit then
            CouponUsePOSTransLine.SetFilter("Entry Type", '%1|%2', CouponUsePOSTransLine."Entry Type"::Coupon, CouponUsePOSTransLine."Entry Type"::FreeText)
        else
            CouponUsePOSTransLine.SetRange("Entry Type", CouponUsePOSTransLine."Entry Type"::Coupon);
        CouponUsePOSTransLine.SetRange("Coupon Function", CouponUsePOSTransLine."Coupon Function"::Use);
        CouponUsePOSTransLine.SetFilter("Coupon Code", '<>%1', '');
        CouponUsePOSTransLine.SetRange("Entry Status", CouponUsePOSTransLine."Entry Status"::" ");

        POSTransaction.CalcFields("Gross Amount", "Line Discount", "Total Discount");
        TransactionTotalAmount := POSTransaction."Gross Amount" + POSTransaction."Line Discount" + POSTransaction."Total Discount";

        TriggerCouponExists := false;
        if CouponUsePOSTransLine.FindSet() then
            repeat
                if CouponHeader.Get(CouponUsePOSTransLine."Coupon Code") then begin
                    if CouponHeader."Calculation Type" = CouponHeader."Calculation Type"::"Triggers Offer" then
                        TriggerCouponExists := true;
                    AboveOrBelowMinimum := false;
                    if CouponHeader."Minimum Trans. Amount" > 0 then
                        if TransactionTotalAmount < CouponHeader."Minimum Trans. Amount" then
                            AboveOrBelowMinimum := true;
                    if CouponHeader."Maximum Trans. Amount" > 0 then
                        if TransactionTotalAmount > CouponHeader."Maximum Trans. Amount" then
                            AboveOrBelowMinimum := true;

                    if (CouponHeader."Calculation Type" <> CouponHeader."Calculation Type"::"Triggers Offer") and
                       (CouponHeader.Status = "LSC Toggle Status"::Enabled) and
                       (not AboveOrBelowMinimum) and
                       (CouponHeader."No. of Items to Trigger" > 0) and
                       (CouponHeader."Apply to No. of Items" > 0)
                    then
                        if CouponHeader.Handling = CouponHeader.Handling::Discount then begin
                            IsHandled := false;
                            OnBeforeInsertPerDiscLineForCoupon(CouponUsePOSTransLine, CouponHeader, POSTransaction."Source Type", CalledFromTotalPressed, IsHandled);
                            if not IsHandled then
                                if InsertPerDiscLineForCpn(CouponUsePOSTransLine, CouponHeader, SelectedItemLinesTEMP, POSTransaction) then
                                    CouponUsePOSTransLine.Modify();
                        end else
                            if CouponHeader.Handling = CouponHeader.Handling::Tender then begin
                                CouponUsePOSTransLine.Amount := 0;
                                CouponUsePOSTransLine.Modify();
                                if not CouponHeader2TEMP.Get(CouponHeader.Code) then begin
                                    CouponHeader2TEMP := CouponHeader;
                                    CouponHeader2TEMP.Insert();
                                end else begin
                                    CouponHeader2TEMP."Apply to No. of Items" := CouponHeader2TEMP."Apply to No. of Items" + CouponHeader."Apply to No. of Items";
                                    CouponHeader2TEMP.Modify();
                                end;
                            end;
                end;
            until CouponUsePOSTransLine.Next() = 0;

        OnAfterInsertPerDiscLineForCouponInApplyCouponsToTransaction(POSTransaction, SelectedItemLinesTEMP, POSTransPeriodicDisc, CalledFromTotalPressed, CollectingOrder);

        if TriggerCouponExists then begin
            POSTransLine2.Reset();
            POSTransLine2.SetRange("Receipt No.", POSTransaction."Receipt No.");
            POSTransLine2.SetRange("Entry Type", POSTransLine2."Entry Type"::Item);
            POSTransLine2.SetRange("Entry Status", POSTransLine2."Entry Status"::" ");
            POSTransLine2.SetRange("Deal Line", false);
            POSTransLine2.SetRange("Exchange Line", false);
            OnAfterInsertPOSTransLineForCouponFilters(POSTransLine2);
            if POSTransLine2.FindSet() then
                repeat
                    Clear(OfferPOSCalc);
                    OfferPOSCalc.SetRange("Receipt No.", POSTransLine2."Receipt No.");
                    OfferPOSCalc.SetRange("Trans. Line No.", POSTransLine2."Line No.");
                    OfferPOSCalc.DeleteAll();
                    POSPriceUtil.InsertTransDiscPercent(POSTransLine2, 0, POSTransPerDisc.DiscType::"Periodic Disc.", '');
                    lPrice := POSTransLine2.Price;
                    lQty := POSTransLine2.Quantity;
                    POSPriceUtil.InsertTransDiscPercent(POSTransLine2, 0, DT.DiscType::"Periodic Disc.", '');
                    POSTransLine2."Promotion No." := '';
                    POSTransLine2."Mix & Match Line No." := 0;
                    POSPriceUtil.InsertTransDiscAmount(POSTransLine2, 0, DT.DiscType::"Periodic Disc.", '');
                    if not POSTransLine2."Price Change" then begin
                        POSPriceUtil.CalcPrice(POSTransLine2, false);
                        if lPrice <> POSTransLine2.Price then begin
                            POSTransLine2.Validate(Quantity, lQty);
                            POSTransLine2.Modify(true);
                        end;
                    end;
                    POSPriceUtil.InitGlobals(POSTransLine2, true);
                    POSPriceUtil.FindPeriodicOffers(POSTransLine2);
                    POSTransLine2.Modify(true);
                until POSTransLine2.Next() = 0;
            POSPriceUtil.CalcPeriodicOnTotalPressed(POSTransaction);
            if POSPriceUtil.IsTransPerDiscType(POSTransaction, PerDiscType::"Mix&Match") then begin
                Splitline.Reset();
                Splitline.SetFilter("Receipt No.", POSTransaction."Receipt No.");
                if Splitline.FindSet() then
                    repeat
                        POSPriceUtil.SplitMixMatchLine(Splitline, PosTransLineTemp1);
                    until Splitline.Next() = 0;
            end;
            POSFunctions.RecalcSlip(POSTransaction);
            POSOfferExtUtility.ReCalcOfferSeq(POSTransaction, DT.DiscType::"Total Discount");
        end;

        CouponHeaderTEMP.Reset();
        CouponHeaderTEMP.DeleteAll();

        POSTransPeriodicDisc.Reset();  //Remove Coupons where Qty does not reach CouponHeader."No. of Items to Trigger"
        POSTransPeriodicDisc.SetRange("Receipt No.", POSTransaction."Receipt No.");
        POSTransPeriodicDisc.SetRange(DiscType, POSTransPeriodicDisc.DiscType::Coupon);
        POSTransPeriodicDisc.SetFilter("Coupon Code", '<>%1', '');
        PosFunc.PosTransDiscSetTableFilter(1, POSTransPeriodicDisc);
        if PosFunc.PosTransDiscFindSetRec(1, POSTransPeriodicDisc) then
            repeat
                CouponHeader.Get(POSTransPeriodicDisc."Coupon Code");
                if not CouponHeaderTEMP.Get(POSTransPeriodicDisc."Coupon Code") then
                    if CouponHeader."No. of Items to Trigger" > 0 then begin
                        CouponHeaderTEMP := CouponHeader;
                        IsHandled := false;
                        OnBeforeInsertCouponHeaderTEMPInApplyCouponsToTransaction(CouponHeaderTEMP, POSTransPeriodicDisc, IsHandled);
                        if not IsHandled then
                            CouponHeaderTEMP.Insert();
                    end;
            until PosFunc.PosTransDiscNextRec(1, 1, POSTransPeriodicDisc) = 0;

        POSTransPeriodicDisc.Reset();
        POSTransPeriodicDisc.SetRange("Receipt No.", POSTransaction."Receipt No.");
        POSTransPeriodicDisc.SetRange(DiscType, POSTransPeriodicDisc.DiscType::Coupon);

        CouponHeaderTEMP.Reset();
        if CouponHeaderTEMP.FindSet() then
            repeat
                LastPOSTransPerDiscLine := 0;
                POSTransPeriodicDisc.SetRange("Coupon Code", CouponHeaderTEMP.Code);
                QtyInTransaction := 0;
                PosFunc.PosTransDiscSetTableFilter(1, POSTransPeriodicDisc);
                if PosFunc.PosTransDiscFindSetRec(1, POSTransPeriodicDisc) then
                    repeat
                        if POSTransPeriodicDisc."Line No." <> LastPOSTransPerDiscLine then begin
                            if ItemPOSTransLine.Get(POSTransaction."Receipt No.", POSTransPeriodicDisc."Line No.") then begin
                                IF ItemPOSTransLine."Scale Item" or ItemPOSTransLine."Price in Barcode" or ItemPOSTransLine."Quantity in Barcode" then
                                    IF ItemPOSTransLine.Quantity > 0 then
                                        ItemPOSTransLine.Quantity := 1
                                    else
                                        ItemPOSTransLine.Quantity := -1;
                                IsHandled := false;
                                OnBeforeAssignQtyInTransactionInApplyCouponsToTransaction(POSTransaction, ItemPOSTransLine, QtyInTransaction, IsHandled);
                                if not IsHandled then
                                    QtyInTransaction := QtyInTransaction + Abs(ItemPOSTransLine.Quantity);
                            end;
                            LastPOSTransPerDiscLine := POSTransPeriodicDisc."Line No.";
                        end;
                    until PosFunc.PosTransDiscNextRec(1, 1, POSTransPeriodicDisc) = 0;
                if not (ItemPOSTransLine."Weight manually Entered" and ItemPOSTransLine."Scale Item") then
                    if QtyInTransaction < CouponHeaderTEMP."No. of Items to Trigger" then
                        PosFunc.PosTransDiscDeleteAllRec(1);
            until CouponHeaderTEMP.Next() = 0;

        POSTransPeriodicDisc.Reset();
        POSTransPeriodicDisc.SetRange("Receipt No.", CouponUsePOSTransLine."Receipt No.");
        POSTransPeriodicDisc.SetRange(DiscType, POSTransPeriodicDisc.DiscType::Coupon);

        CouponUsePOSTransLine.Reset();
        CouponUsePOSTransLine.SetRange("Receipt No.", POSTransaction."Receipt No.");
        if IsCustomerOrderEdit then
            CouponUsePOSTransLine.SetFilter("Entry Type", '%1|%2|%3', CouponUsePOSTransLine."Entry Type"::Coupon, CouponUsePOSTransLine."Entry Type"::FreeText, CouponUsePOSTransLine."Entry Type"::Payment)
        else
            CouponUsePOSTransLine.SetFilter("Entry Type", '%1|%2', CouponUsePOSTransLine."Entry Type"::Coupon, CouponUsePOSTransLine."Entry Type"::Payment);
        CouponUsePOSTransLine.SetRange("Coupon Function", CouponUsePOSTransLine."Coupon Function"::Use);
        CouponUsePOSTransLine.SetRange("Entry Status", CouponUsePOSTransLine."Entry Status"::" ");
        CouponUsePOSTransLine.SetFilter("Coupon Code", '<>%1', '');
        if CouponUsePOSTransLine.FindSet() then
            repeat
                CouponHeader.Get(CouponUsePOSTransLine."Coupon Code");
                if not CouponHeader2TEMP.Get(CouponUsePOSTransLine."Coupon Code") then begin
                    CouponHeader2TEMP := CouponHeader;
                    CouponHeader2TEMP.Insert();
                end
                else begin
                    CouponHeader2TEMP."Apply to No. of Items" := CouponHeader2TEMP."Apply to No. of Items" + CouponHeader."Apply to No. of Items";
                    CouponHeader2TEMP.Modify();
                end;
            until CouponUsePOSTransLine.Next() = 0;

        if CouponHeader2TEMP.FindSet() then
            repeat
                AppliedToNoOfItems := 0;
                SelectedItemLinesTEMP.Reset();
                SelectedItemLinesTEMP.SetRange("Statement No.", CouponHeader2TEMP.Code);
                if SelectedItemLinesTEMP.FindLast() then
                    repeat
                        CouponHeader.Get(CouponHeader2TEMP.Code);
                        POSTransPeriodicDisc.Reset();
                        POSTransPeriodicDisc.SetRange("Receipt No.", POSTransaction."Receipt No.");
                        POSTransPeriodicDisc.SetRange("Coupon Code", CouponHeader2TEMP.Code);
                        POSTransPeriodicDisc.SetRange("Line No.", SelectedItemLinesTEMP."Statement Line No.");
                        OnPeriodicDiscountFilterBeforeQtyAlreadyAppliedZero(POSTransPeriodicDisc, SelectedItemLinesTEMP);
                        QtyAlreadyApplied := 0;
                        POSTransPeriodicDiscLocal.Reset();
                        POSTransPeriodicDiscLocal.SetRange("Receipt No.", POSTransaction."Receipt No.");
                        POSTransPeriodicDiscLocal.SetRange("Line No.", SelectedItemLinesTEMP."Statement Line No.");
                        POSTransPeriodicDiscLocal.SetRange("Coupon Code", CouponHeader2TEMP.Code);
                        OnPeriodicDiscountFilterAfterQtyAlreadyAppliedZero(POSTransPeriodicDiscLocal, SelectedItemLinesTEMP);
                        PosFunc.PosTransDiscSetTableFilter(2, POSTransPeriodicDiscLocal);
                        if PosFunc.PosTransDiscFindSetRec(2, POSTransPeriodicDiscLocal) then
                            repeat
                                QtyAlreadyApplied := QtyAlreadyApplied + POSTransPeriodicDiscLocal."Coupon Quantity";
                            until PosFunc.PosTransDiscNextRec(2, 1, POSTransPeriodicDiscLocal) = 0;
                        if (QtyAlreadyApplied < CouponHeader2TEMP."Apply to No. of Items") or (CouponHeader2TEMP."Apply to Full Transaction") then begin
                            PosFunc.PosTransDiscSetTableFilter(1, POSTransPeriodicDisc);
                            if PosFunc.PosTransDiscFindFirstRec(1, POSTransPeriodicDisc) then
                                if ItemPOSTransLine.Get(POSTransaction."Receipt No.", POSTransPeriodicDisc."Line No.") then begin
                                    IF ItemPOSTransLine."Scale Item" or ItemPOSTransLine."Price in Barcode" or ItemPOSTransLine."Quantity in Barcode" then
                                        IF ItemPOSTransLine.Quantity > 0 then
                                            ItemPOSTransLine.Quantity := 1
                                        else
                                            ItemPOSTransLine.Quantity := -1;
                                    IsHandled := false;
                                    OnBeforeAssigningQtyToUseInApplyCouponsToTransaction(POSTransaction, ItemPOSTransLine, CouponHeader2TEMP, QtyAlreadyApplied, AppliedToNoOfItems, TryToApplyToThisItemLine, QtyToUse, IsHandled);
                                    if not IsHandled then begin
                                        if QtyAlreadyApplied < ItemPOSTransLine.Quantity then
                                            if not CouponHeader2TEMP."Apply to Full Transaction" then
                                                TryToApplyToThisItemLine := CouponHeader2TEMP."Apply to No. of Items" - AppliedToNoOfItems - QtyAlreadyApplied
                                            else
                                                TryToApplyToThisItemLine := ItemPOSTransLine.Quantity
                                        else
                                            TryToApplyToThisItemLine := 0;
                                        if IsLinkedItem(ItemPOSTransLine) and CouponHeader."Affect Linked Item" then begin
                                            ParentLineNo := ItemPOSTransLine."Parent Line";
                                            TryToApplyToThisItemLine := ItemPOSTransLine.Quantity;
                                        end;
                                        if (ParentLineNo <> 0) and (ItemPOSTransLine."Line No." = ParentLineNo) then begin
                                            TryToApplyToThisItemLine := ItemPOSTransLine.Quantity;
                                            ParentLineNo := 0;
                                        end;

                                        if (TryToApplyToThisItemLine >= ItemPOSTransLine.Quantity) or (ItemPOSTransLine."Weight manually Entered" and ItemPOSTransLine."Scale Item") then
                                            QtyToUse := ItemPOSTransLine.Quantity
                                        else
                                            QtyToUse := TryToApplyToThisItemLine;
                                    end;
                                    if QtyToUse > 0 then begin
                                        if (CouponHeader2TEMP.Affects = CouponHeaderAffects::"Last Item Line") or (CouponHeader2TEMP.Affects = CouponHeaderAffects::"Next Item Line") then begin
                                            StopOK := false;
                                            CouponUsePOSTransLine.Reset();
                                            CouponUsePOSTransLine.SetRange("Receipt No.", POSTransaction."Receipt No.");
                                            if IsCustomerOrderEdit then
                                                CouponUsePOSTransLine.SetFilter("Entry Type", '%1|%2', CouponUsePOSTransLine."Entry Type"::Coupon, CouponUsePOSTransLine."Entry Type"::FreeText)
                                            else
                                                CouponUsePOSTransLine.SetRange("Entry Type", CouponUsePOSTransLine."Entry Type"::Coupon);
                                            CouponUsePOSTransLine.SetRange("Coupon Function", CouponUsePOSTransLine."Coupon Function"::Use);
                                            CouponUsePOSTransLine.SetRange("Entry Status", CouponUsePOSTransLine."Entry Status"::" ");
                                            CouponUsePOSTransLine.SetRange("Coupon Code", CouponHeader2TEMP.Code);
                                            if CouponHeader2TEMP.Affects = CouponHeaderAffects::"Next Item Line" then
                                                CouponUsePOSTransLine.SetRange("Coupon Linked to Line No.", ItemPOSTransLine."Line No.")
                                            else
                                                CouponUsePOSTransLine.SetFilter("Line No.", '>%1', ItemPOSTransLine."Line No.");
                                            OnPOSTransLineFilterAfterQtyToUseNotZero(CouponUsePOSTransLine, SelectedItemLinesTEMP);
                                            CouponPOSTransLine := 0;
                                            if CouponUsePOSTransLine.FindSet() then
                                                repeat
                                                    if CouponUsePOSTransLine."Coupon Linked to Line No." = POSTransPeriodicDiscLocal."Line No." then begin
                                                        StopOK := true;
                                                        QtyUsedForCouponLine := 0;
                                                        POSTransPeriodicDiscLocal.SetRange("Line No.");
                                                        POSTransPeriodicDiscLocal.SetRange("Coupon POS Trans. Line No.", CouponUsePOSTransLine."Line No.");
                                                        PosFunc.PosTransDiscSetTableFilter(2, POSTransPeriodicDiscLocal);
                                                        if PosFunc.PosTransDiscFindSetRec(2, POSTransPeriodicDiscLocal) then
                                                            repeat
                                                                QtyUsedForCouponLine := QtyUsedForCouponLine + POSTransPeriodicDiscLocal."Coupon Quantity";
                                                            until PosFunc.PosTransDiscNextRec(2, 1, POSTransPeriodicDiscLocal) = 0;
                                                        if QtyUsedForCouponLine < CouponHeader."Apply to No. of Items" then
                                                            CouponPOSTransLine := CouponUsePOSTransLine."Line No.";
                                                    end;
                                                until (CouponUsePOSTransLine.Next() = 0) or StopOK
                                            else
                                                QtyToUse := 0;
                                        end
                                        else begin
                                            CouponUsePOSTransLine.Reset();
                                            CouponUsePOSTransLine.SetRange("Receipt No.", POSTransaction."Receipt No.");
                                            if IsCustomerOrderEdit then
                                                CouponUsePOSTransLine.SetFilter("Entry Type", '%1|%2', CouponUsePOSTransLine."Entry Type"::Coupon, CouponUsePOSTransLine."Entry Type"::FreeText)
                                            else
                                                CouponUsePOSTransLine.SetRange("Entry Type", CouponUsePOSTransLine."Entry Type"::Coupon);
                                            CouponUsePOSTransLine.SetRange("Coupon Function", CouponUsePOSTransLine."Coupon Function"::Use);
                                            CouponUsePOSTransLine.SetRange("Entry Status", CouponUsePOSTransLine."Entry Status"::" ");
                                            CouponUsePOSTransLine.SetRange("Coupon Code", CouponHeader2TEMP.Code);
                                            OnAfterFilterCouponUsePOSTransLine(CouponUsePOSTransLine, SelectedItemLinesTEMP);
                                            CouponPOSTransLine := 0;
                                            if CouponUsePOSTransLine.FindSet() then
                                                repeat
                                                    QtyUsedForCouponLine := 0;
                                                    POSTransPeriodicDiscLocal.SetRange("Line No.");
                                                    POSTransPeriodicDiscLocal.SetRange("Coupon POS Trans. Line No.", CouponUsePOSTransLine."Line No.");
                                                    PosFunc.PosTransDiscSetTableFilter(2, POSTransPeriodicDiscLocal);
                                                    if PosFunc.PosTransDiscFindSetRec(2, POSTransPeriodicDiscLocal) then
                                                        repeat
                                                            QtyUsedForCouponLine := QtyUsedForCouponLine + POSTransPeriodicDiscLocal."Coupon Quantity";
                                                        until PosFunc.PosTransDiscNextRec(2, 1, POSTransPeriodicDiscLocal) = 0;
                                                    if QtyUsedForCouponLine < CouponHeader."Apply to No. of Items" then
                                                        CouponPOSTransLine := CouponUsePOSTransLine."Line No.";
                                                until (CouponUsePOSTransLine.Next() = 0) or (CouponPOSTransLine > 0);
                                        end;
                                        if CouponPOSTransLine > 0 then begin
                                            POSTransPeriodicDisc.SetRange("Coupon POS Trans. Line No.", CouponPOSTransLine);
                                            PosFunc.PosTransDiscSetTableFilter(1, POSTransPeriodicDisc);
                                            if PosFunc.PosTransDiscFindFirstRec(1, POSTransPeriodicDisc) then;
                                        end;
                                        POSTransPeriodicDisc."Coupon Quantity" := QtyToUse;
                                        AppliedToNoOfItems := AppliedToNoOfItems + QtyToUse;
                                        TryToApplyToThisItemLine := TryToApplyToThisItemLine + QtyToUse;
                                        OnBeforeTransPeriodicDiscUpdate(POSTransPeriodicDisc);
                                        PosFunc.PosTransDiscUpdateRec(POSTransPeriodicDisc);
                                    end;
                                end;
                        end;
                    until SelectedItemLinesTEMP.Next(-1) = 0;
            until CouponHeader2TEMP.Next() = 0;

        MarkUsedCoupons(POSTransaction, CouponHeader2TEMP);

        RetailSetup.Get();
        if RetailSetup."Coupon Discount Function" = RetailSetup."Coupon Discount Function"::Line then begin
            POSTransPeriodicDiscLocal.Reset();
            POSTransPeriodicDiscLocal.SetRange("Receipt No.", POSTransaction."Receipt No.");
            POSTransPeriodicDiscLocal.SetRange(DiscType, POSTransPeriodicDiscLocal.DiscType::Coupon);
            PosFunc.PosTransDiscSetTableFilter(2, POSTransPeriodicDiscLocal);
            if PosFunc.PosTransDiscFindSetRec(2, POSTransPeriodicDiscLocal) then
                repeat
                    POSTransPeriodicDiscLocal.SetRange("Line No.", POSTransPeriodicDiscLocal."Line No.");
                    PosFunc.PosTransDiscSetTableFilter(2, POSTransPeriodicDiscLocal);
                    if PosFunc.PosTransDiscCountRec(2) > 1 then
                        SortPOSTransPeriodicDiscLines(POSTransPeriodicDiscLocal);
                    if PosFunc.PosTransDiscFindLastRec(2, POSTransPeriodicDiscLocal) then;
                    POSTransPeriodicDiscLocal.SetRange("Line No.");
                    PosFunc.PosTransDiscSetTableFilter(2, POSTransPeriodicDiscLocal);
                    PosFunc.PosTransDiscFindRec(2, '=', POSTransPeriodicDiscLocal);
                until PosFunc.PosTransDiscNextRec(2, 1, POSTransPeriodicDiscLocal) = 0;
        end;
        if not POSPriceUtil.IsTransUnchangableDiscounts(POSTransaction) then begin
            OnBeforeDistributingDiscountAmountOnAllItemLinesInApplyCouponsToTransaction(POSTransaction, POSTransPeriodicDisc, CouponHeader2TEMP, SelectedItemLinesTEMP, IsHandled);
            if not IsHandled then begin
                CouponHeader2TEMP.Reset();
                CouponHeader2TEMP.SetRange(Handling, CouponHeader2TEMP.Handling::Discount);
                CouponHeader2TEMP.SetRange("Discount Type", CouponHeader2TEMP."Discount Type"::"Discount Amount");
                if CouponHeader2TEMP.FindSet() then
                    repeat
                        CouponHeader2TEMP.Value := 0;
                        CouponUsePOSTransLine.Reset();
                        CouponUsePOSTransLine.SetRange("Receipt No.", POSTransaction."Receipt No.");
                        if IsCustomerOrderEdit then
                            CouponUsePOSTransLine.SetFilter("Entry Type", '%1|%2', CouponUsePOSTransLine."Entry Type"::Coupon, CouponUsePOSTransLine."Entry Type"::FreeText)
                        else
                            CouponUsePOSTransLine.SetRange("Entry Type", CouponUsePOSTransLine."Entry Type"::Coupon);
                        CouponUsePOSTransLine.SetFilter("Coupon Code", '<>%1', '');
                        CouponUsePOSTransLine.SetRange("Entry Status", CouponUsePOSTransLine."Entry Status"::" ");
                        CouponUsePOSTransLine.SetRange("Coupon Function", CouponUsePOSTransLine."Coupon Function"::Use);
                        if CouponUsePOSTransLine.FindSet() then
                            repeat
                                if not CouponHeader2TEMP."Apply to Full Transaction" then
                                    CouponHeader2TEMP.Value := CouponHeader2TEMP.Value +
                                      (CouponUsePOSTransLine."Coupon Amount" * CouponHeader2TEMP."Apply to No. of Items")
                                else
                                    CouponHeader2TEMP.Value := CouponHeader2TEMP.Value + CouponUsePOSTransLine."Coupon Amount";
                            until CouponUsePOSTransLine.Next() = 0;

                        SelectedItemLinesTEMP.Reset();
                        SelectedItemLinesTEMP.SetRange("Statement No.", CouponHeader2TEMP.Code);
                        SelectedItemLinesTEMP.Ascending(false);
                        if SelectedItemLinesTEMP.FindSet() then
                            repeat
                                POSTransPeriodicDisc.Reset();
                                POSTransPeriodicDisc.SetRange("Receipt No.", POSTransaction."Receipt No.");
                                POSTransPeriodicDisc.SetRange("Coupon Code", CouponHeader2TEMP.Code);
                                POSTransPeriodicDisc.SetRange("Line No.", SelectedItemLinesTEMP."Statement Line No.");
                                PosFunc.PosTransDiscSetTableFilter(1, POSTransPeriodicDisc);
                                if PosFunc.PosTransDiscFindSetRec(1, POSTransPeriodicDisc) then
                                    repeat
                                        DiscountAmountThisLine := POSTransPeriodicDisc."Discount Amount";
                                        if DiscountAmountThisLine = 0 then begin
                                            if not CouponHeader2TEMP."Apply to Full Transaction" then
                                                DiscountAmountThisLine := POSTransPeriodicDisc."Coupon Discount Amount" * POSTransPeriodicDisc."Coupon Quantity"
                                            else
                                                DiscountAmountThisLine := POSTransPeriodicDisc."Coupon Discount Amount";
                                        end;
                                        if DiscountAmountThisLine > CouponHeader2TEMP.Value then
                                            DiscountAmountThisLine := CouponHeader2TEMP.Value;
                                        if (DiscountAmountThisLine >= CouponHeader2TEMP.Value) or (POSTransPeriodicDisc."Coupon Quantity" <> 1) then begin
                                            if POSTransLine2.Get(POSTransaction."Receipt No.", POSTransPeriodicDisc."Line No.") then begin
                                                if DiscountAmountThisLine > CouponHeader2TEMP.Value then
                                                    DiscountAmountThisLine := CouponHeader2TEMP.Value;
                                                POSTransPeriodicDisc."Discount Amount" := DiscountAmountThisLine;
                                                POSTransPeriodicDisc."Coupon Discount Amount" := DiscountAmountThisLine;
                                                if POSTransPeriodicDisc."Discount Amount" = 0 then
                                                    PosFunc.PosTransDiscDeleteRec(POSTransPeriodicDisc)
                                                else begin
                                                    LineAmountWithoutDiscounts := POSTransLine2.Price * POSTransLine2.Quantity;
                                                    if LineAmountWithoutDiscounts > 0 then
                                                        POSTransPeriodicDisc."Discount %" := POSTransPeriodicDisc."Discount Amount" / LineAmountWithoutDiscounts * 100
                                                    else
                                                        POSTransPeriodicDisc."Discount %" := 0;
                                                    PosFunc.PosTransDiscUpdateRec(POSTransPeriodicDisc);
                                                end;
                                                CouponHeader2TEMP.Value := CouponHeader2TEMP.Value - DiscountAmountThisLine;
                                                POSTransLine2.CalcPrices();
                                                POSTransLine2.Modify();
                                            end;
                                        end else
                                            CouponHeader2TEMP.Value := CouponHeader2TEMP.Value - DiscountAmountThisLine;
                                    until PosFunc.PosTransDiscNextRec(1, 1, POSTransPeriodicDisc) = 0;
                            until SelectedItemLinesTEMP.Next() = 0;
                    until CouponHeader2TEMP.Next() = 0;
            end;
        end;

        if (QtyUsedForCouponLine > 0) and (POSSESSION.GetValue("LSC POS Tag"::"COPY_TR_SKYP_RETRVDFROMRCPTCPN") = 'YES') then begin
            POSSESSION.SetValue("LSC POS Tag"::"COPY_TR_SKYP_RETRVDFROMRCPT", 'YES');
            POSOfferExtUtility.ReCalcOfferSeq(POSTransaction, POSTransPeriodicDisc.DiscType::Coupon);
            POSSESSION.SetValue("LSC POS Tag"::"COPY_TR_SKYP_RETRVDFROMRCPT", '');
        end else begin
            CalcCoupon := true;
            if CalledFromTotalPressed and (RetailSetup."Coupon Discount Sequence" >= RetailSetup."Total Discount Offer Sequence") then
                CalcCoupon := false;
            if CalcCoupon then
                POSOfferExtUtility.ReCalcOfferSeq(POSTransaction, POSTransPeriodicDisc.DiscType::Coupon);
        end;

        PosTerminal.Get(POSTransaction."POS Terminal No.");
        if (POSTransaction."Source Type" = POSTransaction."Source Type"::Stationary) and (PosTerminal."Terminal Type" = PosTerminal."Terminal Type"::"POS Terminal") then
            PosTransFunc.NotUsedCouponsCheckInputNeeded(POSTransaction);
    end;

    local procedure IsLinkedItem(var ItemPOSTransLine: Record "LSC POS Trans. Line"): Boolean
    begin
        exit(ItemPOSTransLine."Parent Line" <> ItemPOSTransLine."Line No.");
    end;

    procedure InsertCpnPOSTransPerDiscLine(var ItemPOSTransLine: Record "LSC POS Trans. Line"; CouponHeader: Record "LSC Coupon Header"; CouponUsePOSTransLine: Record "LSC POS Trans. Line"; var SelItemLineTEMP: Record "LSC Cash Declaration" temporary; POSTransaction: Record "LSC POS Transaction"; var CouponAmount: Decimal)
    var
        RetailPriceUtils: Codeunit "LSC Retail Price Utils";
        CpnAmt: Decimal;
        UnitPrc: Decimal;
        LastEntryNo: Integer;
        GottenRetailSetup, IsHandled : Boolean;
    begin
        OnBeforeInsertCpnPOSTransPerDiscLine(ItemPOSTransLine, CouponHeader, CouponUsePOSTransLine, SelItemLineTEMP, POSTransaction, CouponAmount, IsHandled);

        if IsHandled then
            exit;

        if not GottenRetailSetup then begin
            RetailSetup.Get();
            GottenRetailSetup := true;
        end;

        POSTransPeriodicDisc.Reset();
        POSTransPeriodicDisc.SetRange("Receipt No.", ItemPOSTransLine."Receipt No.");
        POSTransPeriodicDisc.SetRange("Line No.", ItemPOSTransLine."Line No.");
        PosFunc.PosTransDiscSetTableFilter(1, POSTransPeriodicDisc);
        if PosFunc.PosTransDiscFindLastRec(1, POSTransPeriodicDisc) then
            LastEntryNo := POSTransPeriodicDisc."No."
        else
            LastEntryNo := 0;

        Clear(POSTransPeriodicDisc);
        POSTransPeriodicDisc."Receipt No." := ItemPOSTransLine."Receipt No.";
        POSTransPeriodicDisc."Line No." := ItemPOSTransLine."Line No.";
        POSTransPeriodicDisc."No." := LastEntryNo + 1;
        POSTransPeriodicDisc."Coupon POS Trans. Line No." := CouponUsePOSTransLine."Line No.";
        POSTransPeriodicDisc.DiscType := POSTransPeriodicDisc.DiscType::Coupon;
        POSTransPeriodicDisc."Coupon Code" := CouponHeader.Code;
        POSTransPeriodicDisc."Coupon Tender Amount" := 0;
        if CouponHeader."Discount Type" = CouponHeader."Discount Type"::"Discount Amount" then begin
            POSTransPeriodicDisc."Coupon Discount %" := 0;
            POSTransPeriodicDisc."Coupon Discount Amount" := CouponUsePOSTransLine."Coupon Amount";
            if (CouponHeader."Multiply Value Period ID" <> '') and (CouponHeader."Multiply Value" <> 0) then
                if RetailPriceUtils.DiscValPerValid(CouponHeader."Multiply Value Period ID", POSTransaction."Trans. Date", POSTransaction."Trans Time") then
                    POSTransPeriodicDisc."Coupon Discount Amount" := POSTransPeriodicDisc."Coupon Discount Amount" * CouponHeader."Multiply Value";

            IsHandled := false;
            OnBeforeAssigningCouponDiscAmountInInsertCpnPOSTransPerDiscLine(POSTransaction, ItemPOSTransLine, POSTransPeriodicDisc, CouponHeader, CouponAmount, IsHandled);
            if not IsHandled then begin
                if POSTransPeriodicDisc."Coupon Discount Amount" > ItemPOSTransLine.Amount then
                    POSTransPeriodicDisc."Coupon Discount Amount" := ItemPOSTransLine.Amount;

                CouponAmount -= POSTransPeriodicDisc."Coupon Discount Amount";

                if (CouponHeader."Maximum Trans. Amount" > 0) and (POSTransPeriodicDisc."Coupon Discount Amount" > CouponHeader."Maximum Trans. Amount") then
                    POSTransPeriodicDisc."Coupon Discount Amount" := CouponHeader."Maximum Trans. Amount";
                if CouponHeader.Handling = CouponHeader.Handling::Tender then
                    POSTransPeriodicDisc."Coupon Tender Amount" := CouponHeader.Value;
            end;
        end
        else begin
            POSTransPeriodicDisc."Coupon Discount %" := CouponUsePOSTransLine."Coupon Discount %";
            if (CouponHeader."Multiply Value Period ID" <> '') and (CouponHeader."Multiply Value" > 0) then
                if RetailPriceUtils.DiscValPerValid(CouponHeader."Multiply Value Period ID", POSTransaction."Trans. Date", POSTransaction."Trans Time") then
                    POSTransPeriodicDisc."Coupon Discount %" := POSTransPeriodicDisc."Coupon Discount %" * CouponHeader."Multiply Value";

            if CouponHeader."Maximum Trans. Amount" > 0 then begin
                if ItemPOSTransLine.Quantity > 0 then
                    UnitPrc := ItemPOSTransLine.Amount / ItemPOSTransLine.Quantity
                else
                    UnitPrc := ItemPOSTransLine."Net Price" + ItemPOSTransLine."VAT Amount";
                CpnAmt := Round(UnitPrc * POSTransPeriodicDisc."Coupon Discount %" / 100, 0.01);
                if CpnAmt > ItemPOSTransLine.Amount then
                    CpnAmt := ItemPOSTransLine.Amount;
                if CpnAmt > CouponHeader."Maximum Trans. Amount" then
                    POSTransPeriodicDisc."Coupon Discount %" := Round(CouponHeader."Maximum Trans. Amount" / UnitPrc * 100, 0.01);
            end;

            POSTransPeriodicDisc."Coupon Discount Amount" := 0;
        end;
        POSTransPeriodicDisc."Sequence Code" := RetailSetup."Coupon Discount Sequence";
        POSTransPeriodicDisc."Sequence Function" := RetailSetup."Coupon Discount Function";
        POSTransPeriodicDisc."Manual Selection" := true;
        PosFunc.PosTransDiscUpdateRec(POSTransPeriodicDisc);

        if ItemPOSTransLine.Quantity <> 0 then begin
            Clear(SelItemLineTEMP);
            SelItemLineTEMP."Statement No." := CouponHeader.Code;
            SelItemLineTEMP."Statement Line No." := ItemPOSTransLine."Line No.";
            if not CouponHeader."Apply to Full Transaction" then
                SelItemLineTEMP.Amount := Round(ItemPOSTransLine.Amount / ItemPOSTransLine.Quantity, 0.01)
            else
                SelItemLineTEMP.Amount := ItemPOSTransLine.Amount;
            OnBeforeInsertCashDeclaration(SelItemLineTEMP, CouponUsePOSTransLine);

            if SelItemLineTEMP.Insert() then;
        end;
    end;

    procedure DeleteLinkedPOSTransDiscLines(POSTransLineForCpn: Record "LSC POS Trans. Line"; var SelItemLineTEMP: Record "LSC Cash Declaration" temporary)
    begin
        POSTransPeriodicDisc.Reset();
        POSTransPeriodicDisc.SetRange("Receipt No.", POSTransLineForCpn."Receipt No.");
        POSTransPeriodicDisc.SetRange("Line No.", POSTransLineForCpn."Line No.");
        POSTransPeriodicDisc.SetRange(DiscType, POSTransPeriodicDisc.DiscType::Coupon);
        PosFunc.PosTransDiscSetTableFilter(3, POSTransPeriodicDisc);
        if PosFunc.PosTransDiscFindSetRec(3, POSTransPeriodicDisc) then
            repeat
                PosFunc.PosTransDiscDeleteRec(POSTransPeriodicDisc);
                SelItemLineTEMP.SetRange("Statement Line No.", POSTransLineForCouponDiscTEMP."Line No.");
                if SelItemLineTEMP.FindFirst() then
                    SelItemLineTEMP.Delete();
            until PosFunc.PosTransDiscNextRec(3, 1, POSTransPeriodicDisc) = 0;
    end;

    procedure CreateCouponBarcode(CouponHeader: Record "LSC Coupon Header"; SequenceNumber: Integer; var ErrorText: Text[250]) BarcodeNo: Code[22]
    var
        BarcodeMask: Record "LSC Barcode Mask";
        BarcodeMaskSegment: Record "LSC Barcode Mask Segment";
        BarcodeMaskCharacter: Record "LSC Barcode Mask Character";
        WrkCouponHeader: Record "LSC Coupon Header";
        CouponEntry: Record "LSC Coupon Entry";
        NoSeries: Codeunit "No. Series";
        WrkString: Text[250];
        Chr: Text[30];
        WrkCode: Code[22];
        WrkValueDate: Date;
        DiscountPercentageOrAmt: Decimal;
        I: Integer;
        ElementType: Integer;
        SequenceLength: Integer;
        NumberSeriesLength: Integer;
        Chk: Integer;
        Text023: Label 'The %1 in %2 %3 must be greater than 0. See field %4.';
        Text024: Label 'The %1 in %2 %3 must contain a DateFormula.';
        Text025: Label 'The %1 in %2 %3 must be filled out. See %4 in %5 %6.';
        IsHandled: Boolean;
    begin
        OnBeforeCreateCouponBarcode(CouponHeader, SequenceNumber, ErrorText, IsHandled);
        if IsHandled then
            exit;

        ErrorText := '';
        if CouponHeader."Barcode Mask" = '' then begin
            BarcodeNo := CouponHeader."Code";
            ErrorText := StrSubstNo(Text021, CouponHeader."Code");
            exit;
        end;

        BarcodeNo := '';
        BarcodeMask.Reset();
        BarcodeMask.SetRange(Mask, CouponHeader."Barcode Mask");
        if not BarcodeMask.FindFirst() then begin
            BarcodeNo := CouponHeader."Code";
            ErrorText := StrSubstNo(Text022, CouponHeader."Barcode Mask", CouponHeader."Code");
            exit;
        end;
        BarcodeMaskSegment.Reset();
        BarcodeMaskSegment.SetRange("Mask Entry No.", BarcodeMask."Entry No.");
        for I := 1 to 8 do begin
            case I of
                1:
                    ElementType := CouponHeader."Barcode Element 1".AsInteger();
                2:
                    ElementType := CouponHeader."Barcode Element 2".AsInteger();
                3:
                    ElementType := CouponHeader."Barcode Element 3".AsInteger();
                4:
                    ElementType := CouponHeader."Barcode Element 4".AsInteger();
                5:
                    ElementType := CouponHeader."Barcode Element 5".AsInteger();
                6:
                    ElementType := CouponHeader."Barcode Element 6".AsInteger();
                7:
                    ElementType := CouponHeader."Barcode Element 7".AsInteger();
                8:
                    ElementType := CouponHeader."Barcode Element 8".AsInteger();
            end;
            case ElementType of
                WrkCouponHeader."Barcode Element 1"::Prefix.AsInteger():
                    BarcodeNo := BarcodeNo + BarcodeMask.Prefix;
                WrkCouponHeader."Barcode Element 1"::"Coupon Reference No.".AsInteger():
                    begin
                        BarcodeMaskCharacter.Get(BarcodeMaskCharacter."Character Type"::"Coupon Reference");
                        BarcodeMaskSegment.SetRange("Char", BarcodeMaskCharacter.Character);
                        BarcodeMaskSegment.FindFirst();
                        BarcodeNo := BarcodeNo + CopyStr('0000000000000000000000', 1, BarcodeMaskSegment.Length - StrLen(CouponHeader."Coupon Reference No.")) + CouponHeader."Coupon Reference No.";
                    end;
                WrkCouponHeader."Barcode Element 1"::"Discount %".AsInteger(),
                WrkCouponHeader."Barcode Element 1"::"Discount Amount".AsInteger():
                    begin
                        DiscountPercentageOrAmt := CouponHeader.Value;
                        if DiscountPercentageOrAmt <= 0 then begin
                            BarcodeNo := CouponHeader."Code";
                            ErrorText := StrSubstNo(Text023, Format(CouponHeader."Barcode Element 1"), CouponHeader.TableCaption, CouponHeader."Code", CouponHeader.FieldCaption(Value));
                            exit;
                        end;
                        BarcodeMaskCharacter.Get(BarcodeMaskCharacter."Character Type"::Price);
                        BarcodeMaskSegment.SetRange("Char", BarcodeMaskCharacter.Character);
                        BarcodeMaskSegment.FindFirst();
                        BarcodeNo := BarcodeNo + ReturnDiscount(DiscountPercentageOrAmt, BarcodeMaskSegment.Decimals, BarcodeMaskSegment);
                    end;
                WrkCouponHeader."Barcode Element 1"::"First Valid Date (DDMMYY)".AsInteger():
                    begin
                        if Format(CouponHeader."First Valid Date Formula") = '' then begin
                            BarcodeNo := CouponHeader."Code";
                            ErrorText := StrSubstNo(Text024, CouponHeader.FieldCaption("First Valid Date Formula"), CouponHeader.TableCaption, CouponHeader."Code");
                            exit;
                        end;
                        WrkValueDate := CalcDate(CouponHeader."First Valid Date Formula", Today);
                        CouponEntry."First Valid Date" := WrkValueDate;
                        BarcodeNo := BarcodeNo + Format(CouponEntry."First Valid Date", 0, '<Day,2><Month,2><Year>');
                    end;
                WrkCouponHeader."Barcode Element 1"::"Last Valid Date (DDMMYY)".AsInteger():
                    begin
                        if Format(CouponHeader."Last Valid Date Formula") = '' then begin
                            BarcodeNo := CouponHeader."Code";
                            ErrorText := StrSubstNo(Text024, CouponHeader.FieldCaption("Last Valid Date Formula"), CouponHeader.TableCaption, CouponHeader.Code);
                            exit;
                        end;
                        WrkValueDate := CalcDate(CouponHeader."Last Valid Date Formula", Today);
                        CouponEntry."Last Valid Date" := WrkValueDate;
                        BarcodeNo := BarcodeNo + Format(CouponEntry."Last Valid Date", 0, '<Day,2><Month,2><Year>');
                    end;
                WrkCouponHeader."Barcode Element 1"::"Sequence No.".AsInteger():
                    begin
                        if not BarcodeMaskCharacter.Get(BarcodeMaskCharacter."Character Type"::"Serial No.") then
                            BarcodeMaskCharacter.Get(BarcodeMaskCharacter."Character Type"::"Any No.");
                        BarcodeMaskSegment.SetRange("Char", BarcodeMaskCharacter.Character);
                        BarcodeMaskSegment.FindFirst();
                        SequenceLength := BarcodeMaskSegment.Length;
                        WrkString := '00000000000000000000' + Format(SequenceNumber);
                        WrkString := CopyStr(WrkString, StrLen(WrkString) - SequenceLength + 1, SequenceLength);
                        BarcodeNo := BarcodeNo + WrkString;
                        CouponEntry."Sequence No." := SequenceNumber;
                    end;
                WrkCouponHeader."Barcode Element 1"::"Any Number".AsInteger():
                    begin
                        BarcodeMaskCharacter.Get(BarcodeMaskCharacter."Character Type"::"Any No.");
                        BarcodeMaskSegment.SetRange("Char", BarcodeMaskCharacter.Character);
                        BarcodeMaskSegment.FindFirst();
                        SequenceLength := BarcodeMaskSegment.Length;
                        WrkString := '00000000000000000000' + Format(SequenceNumber);
                        WrkString := CopyStr(WrkString, StrLen(WrkString) - SequenceLength + 1, SequenceLength);
                        BarcodeNo := BarcodeNo + WrkString;
                        CouponEntry."Sequence No." := SequenceNumber;
                    end;
                WrkCouponHeader."Barcode Element 1"::"Number Series".AsInteger():
                    begin
                        if BarcodeMask."Number Series" = '' then begin
                            BarcodeNo := CouponHeader."Code";
                            ErrorText := StrSubstNo(Text025, BarcodeMask.FieldCaption("Number Series"), BarcodeMask.TableCaption, BarcodeMask.Mask,
                              CouponHeader.FieldCaption("Barcode Mask"), CouponHeader.TableCaption, CouponHeader."Code");
                            exit;
                        end;
                        BarcodeMaskCharacter.Get(BarcodeMaskCharacter."Character Type"::"Number Series");
                        BarcodeMaskSegment.SetRange("Char", BarcodeMaskCharacter.Character);
                        BarcodeMaskSegment.FindFirst();
                        WrkCode := NoSeries.GetNextNo(BarcodeMask."Number Series", Today);
                        OnAfterGetNextNoSeriesCoupon(WrkCode, BarcodeMask, CouponHeader);
                        NumberSeriesLength := BarcodeMaskSegment.Length;
                        WrkString := '00000000000000000000' + WrkCode;
                        WrkString := CopyStr(WrkString, StrLen(WrkString) - NumberSeriesLength + 1, NumberSeriesLength);
                        BarcodeNo := BarcodeNo + WrkString;
                    end;
                CouponHeader."Barcode Element 1"::"Check Digit".AsInteger():
                    begin
                        if StrLen(BarcodeNo) mod 2 = 0 then
                            Chk := 1 + StrCheckSum(BarcodeNo, CopyStr('1313131313131313131313', 1, StrLen(BarcodeNo)))
                        else
                            Chk := 1 + StrCheckSum(BarcodeNo, CopyStr('3131313131313131313131', 1, StrLen(BarcodeNo)));
                        Chr := SelectStr(Chk, '0,1,2,3,4,5,6,7,8,9');
                        BarcodeNo := BarcodeNo + Chr;
                    end;
            end;
        end;
    end;

    procedure UpdateSelItemsForCpnLine(POSTransLine: Record "LSC POS Trans. Line"; var SelectedItemsTEMP: Record "LSC Toplist Work Table" temporary; var LineFnd: Boolean; var NoOfItms: Decimal)
    begin
        if not SelectedItemsTEMP.Get(0, '', '', POSTransLine.Number) then begin
            SelectedItemsTEMP."No." := POSTransLine.Number;
            SelectedItemsTEMP.Amount := POSTransLine.Quantity * POSTransLine.Price;
            SelectedItemsTEMP."Qty." := POSTransLine.Quantity;
            SelectedItemsTEMP.Insert();
        end else begin
            SelectedItemsTEMP.Amount := SelectedItemsTEMP.Amount + (POSTransLine.Quantity * POSTransLine.Price);
            SelectedItemsTEMP."Qty." := SelectedItemsTEMP."Qty." + POSTransLine.Quantity;
            SelectedItemsTEMP.Modify();
        end;
        LineFnd := true;
        NoOfItms := NoOfItms + GetCouponUnitQty(POSTransLine);
    end;

    procedure ReturnValueFromBarc(CouponHdr: Record "LSC Coupon Header"; CouponBarcode: Code[22]): Decimal
    var
        BarcodeMask: Record "LSC Barcode Mask";
        BarcodeMaskSegment: Record "LSC Barcode Mask Segment";
        RetValue: Decimal;
        BarcodeElementNo: Integer;
        Ix: Integer;
        LookForElementType: Integer;
        CurrElementType: Integer;
        ValueStartPosition: Integer;
        ValueLength: Integer;
        NoOfDecimals: Integer;
        IsHandled: Boolean;
    begin
        if (CouponHdr."Discount Type" <> CouponHdr."Discount Type"::"Discount Amount") and (CouponHdr."Discount Type" <> CouponHdr."Discount Type"::"Discount %") then
            exit(0);

        if (CouponHdr."Barcode Mask" = '') or (CouponBarcode = '') then
            exit(0);

        BarcodeMask.Reset();
        BarcodeMask.SetCurrentKey(Mask);
        BarcodeMask.SetRange(Mask, CouponHdr."Barcode Mask");
        BarcodeMask.SetRange(Type, BarcodeMask.Type::Coupon);
        if not BarcodeMask.FindFirst() then
            exit(0);

        BarcodeElementNo := 0;
        Ix := 1;
        repeat
            if CouponHdr."Discount Type" = CouponHdr."Discount Type"::"Discount Amount" then
                LookForElementType := CouponHdr."Barcode Element 1"::"Discount Amount".AsInteger()
            else
                LookForElementType := CouponHdr."Barcode Element 1"::"Discount %".AsInteger();
            case Ix of
                1:
                    CurrElementType := CouponHdr."Barcode Element 1".AsInteger();
                2:
                    CurrElementType := CouponHdr."Barcode Element 2".AsInteger();
                3:
                    CurrElementType := CouponHdr."Barcode Element 3".AsInteger();
                4:
                    CurrElementType := CouponHdr."Barcode Element 4".AsInteger();
                5:
                    CurrElementType := CouponHdr."Barcode Element 5".AsInteger();
                6:
                    CurrElementType := CouponHdr."Barcode Element 6".AsInteger();
                7:
                    CurrElementType := CouponHdr."Barcode Element 7".AsInteger();
                8:
                    CurrElementType := CouponHdr."Barcode Element 8".AsInteger();
            end;
            if CurrElementType = LookForElementType then
                BarcodeElementNo := Ix;
            Ix := Ix + 1;
        until (Ix > 8) or (BarcodeElementNo > 0);

        if BarcodeElementNo = 0 then
            exit(0);

        OnReturnValueFromBarcBeforeHandleRetValue(CouponHdr, CouponBarcode, BarcodeElementNo, BarcodeMask, RetValue, IsHandled);
        if IsHandled then
            exit(RetValue);

        ValueStartPosition := 1;
        ValueLength := StrLen(BarcodeMask.Prefix);
        NoOfDecimals := 0;

        if BarcodeElementNo > 1 then begin
            Ix := 1;
            ValueStartPosition := ValueLength + 1;
            BarcodeMaskSegment.SetRange("Mask Entry No.", BarcodeMask."Entry No.");
            if BarcodeMaskSegment.FindSet() then
                repeat
                    Ix := Ix + 1;
                    if Ix = BarcodeElementNo then begin
                        ValueLength := BarcodeMaskSegment.Length;
                        NoOfDecimals := BarcodeMaskSegment.Decimals;
                    end else
                        ValueStartPosition := ValueStartPosition + BarcodeMaskSegment.Length;
                until (BarcodeMaskSegment.Next() = 0) or (Ix = BarcodeElementNo);
        end;
        if not Evaluate(RetValue, CopyStr(CouponBarcode, ValueStartPosition, ValueLength)) then
            RetValue := 0;
        if NoOfDecimals > 0 then
            RetValue := Round(RetValue / Power(10, NoOfDecimals), 1 / Power(10, NoOfDecimals))
        else
            RetValue := Round(RetValue, 1);
        exit(RetValue);
    end;

    procedure GetMemberCouponList(var MemberCouponBuffer: Record "LSC Member Coupon Buffer" temporary; MemberAccountNo: Code[20]; StoreNo: Code[10]; CheckPriceGroup_p: Boolean)
    var
        CouponHeader: Record "LSC Coupon Header";
        CouponEntry: Record "LSC Coupon Entry";
        ErrorMsg: Text[250];
    begin
        CouponEntry.Reset();
        CouponEntry.SetCurrentKey("Member Account No.", Status);
        CouponEntry.SetRange("Member Account No.", MemberAccountNo);
        CouponEntry.SetRange(Status, CouponEntry.Status::Open);
        CouponEntry.SetRange("Coupon Function", CouponEntry."Coupon Function"::Issue);
        CouponEntry.SetLoadFields("Coupon Code", Barcode, "Store No.", "POS Terminal No.", "Transaction No.", "Line No.", "First Valid Date", "Last Valid Date", Status, Value);
        OnGetMemberCouponListOnBeforeCouponEntryFindSet(CouponEntry);
        if CouponEntry.FindSet() then
            repeat
                if GetCouponHeader(CouponHeader, CouponEntry."Coupon Code") then
                    if ValidateCouponHeader(CouponHeader, CouponEntry.Barcode, StoreNo, CheckPriceGroup_p, ErrorMsg, CouponEntry) then
                        if ValidateCouponEntry(CouponHeader, CouponEntry, CouponEntry.Barcode, ErrorMsg) then
                            if not MemberCouponBuffer.Get(CouponEntry."Store No.", CouponEntry."POS Terminal No.", CouponEntry."Transaction No.", CouponEntry."Coupon Code", CouponEntry."Line No.") then begin
                                MemberCouponBuffer."Store No." := CouponEntry."Store No.";
                                MemberCouponBuffer."POS Terminal No." := CouponEntry."POS Terminal No.";
                                MemberCouponBuffer."Transaction No." := CouponEntry."Transaction No.";
                                MemberCouponBuffer."Coupon Code" := CouponEntry."Coupon Code";
                                MemberCouponBuffer."Line No." := CouponEntry."Line No.";
                                MemberCouponBuffer.Description := CouponHeader.Description;
                                MemberCouponBuffer.Barcode := CouponEntry.Barcode;
                                MemberCouponBuffer."First Valid Date" := CouponEntry."First Valid Date";
                                MemberCouponBuffer."Last Valid Date" := CouponEntry."Last Valid Date";
                                OnBeforeMemberCouponBufferInsert(MemberCouponBuffer, CouponEntry);
                                MemberCouponBuffer.Insert();
                            end;
            until CouponEntry.Next() = 0;
    end;

    procedure AddCouponFromPanelToTransaction(CouponEntry: Record "LSC Coupon Entry"; POSMenuLine: Record "LSC POS Menu Line"): Boolean
    var
        NewPOSMenuLine: Record "LSC POS Menu Line";
        POSTransaction: Codeunit "LSC POS Transaction";
        NewKeyNo: Integer;
    begin
        NewPOSMenuLine.SetRange("Profile ID", POSMenuLine."Profile ID");
        NewPOSMenuLine.SetRange("Menu ID", POSMenuLine."Menu ID");
        if NewPOSMenuLine.FindLast() then
            NewKeyNo := NewPOSMenuLine."Key No." + 1
        else
            NewKeyNo := POSMenuLine."Key No." + 1;

        NewPOSMenuLine.Init();
        NewPOSMenuLine."Profile ID" := POSMenuLine."Profile ID";
        NewPOSMenuLine."Menu ID" := POSMenuLine."Menu ID";
        NewPOSMenuLine."Key No." := NewKeyNo;
        NewPOSMenuLine.Command := Format(Enum::"LSC POS Command"::COUPON);
        if CouponEntry.Barcode <> '' then
            NewPOSMenuLine.Parameter := CouponEntry.Barcode
        else
            NewPOSMenuLine.Parameter := CouponEntry."Coupon Code";

        exit(POSTransaction.RunCommand(NewPOSMenuLine));
    end;

    procedure IssueCouponPublic(CouponCode: Code[10]; SequenceNumber: Integer; var CouponEntry: Record "LSC Coupon Entry"; CpnAmt: Decimal; MemberAccountNo: Code[20]; FBPLedgerEntryNo: Integer) ErrorText: Text[1000]
    begin
        ErrorText := IssueCoupon(CouponCode, SequenceNumber, CouponEntry, CpnAmt, MemberAccountNo, FBPLedgerEntryNo);
    end;

    procedure ReturnCouponHeaderPublic(CouponBarcode: Code[22]; POSTerminalNo: Code[10]; var CouponHeader: Record "LSC Coupon Header"; var CouponEntry: Record "LSC Coupon Entry"; var ErrorMsg: Text[250])
    begin
        ReturnCouponHeader(CouponBarcode, POSTerminalNo, CouponHeader, CouponEntry, ErrorMsg);
    end;

    procedure CheckForExcludeLinesPublic(ItemPOSTransLine: Record "LSC POS Trans. Line"; CouponCode: Code[10]): Boolean
    begin
        exit(CheckForExcludeLines(ItemPOSTransLine, CouponCode));
    end;

    procedure ReturnNoOfItemsForCouponPublic(CouponHeader: Record "LSC Coupon Header"; POSTransaction: Record "LSC POS Transaction"; var SelectedItemsTEMP: Record "LSC Toplist Work Table" temporary) NoOfItems: Decimal
    begin
        exit(ReturnNoOfItemsForCoupon(CouponHeader, POSTransaction, SelectedItemsTEMP));
    end;

    #endregion

    #region Internal procedures
    internal procedure IssueCoupon(CouponCode: Code[10]; SequenceNumber: Integer; var CouponEntry: Record "LSC Coupon Entry"; CpnAmt: Decimal; MemberAccountNo: Code[20]; FBPLedgerEntryNo: Integer) ErrorText: Text[1000]
    var
        CouponHeader: Record "LSC Coupon Header";
        BarcodeMask: Record "LSC Barcode Mask";
        LastEntryNo: Integer;
        Text020: Label 'Coupon Header %1 not found.';
        IsHandled: Boolean;
    begin
        OnBeforeIssueCoupon(CouponCode, SequenceNumber, CouponEntry, CpnAmt, MemberAccountNo, FBPLedgerEntryNo, IsHandled);
        if IsHandled then
            exit;

        Clear(CouponEntry);
        ErrorText := '';

        if not CouponHeader.Get(CouponCode) then begin
            ErrorText := StrSubstNo(Text020, CouponCode);
            exit;
        end;

        if CouponHeader."Barcode Mask" = '' then begin
            ErrorText := StrSubstNo(Text021, CouponCode);
            exit;
        end;

        BarcodeMask.Reset();
        BarcodeMask.SetRange(Type, BarcodeMask.Type::Coupon);
        BarcodeMask.SetRange(Mask, CouponHeader."Barcode Mask");
        if BarcodeMask.IsEmpty() then begin
            ErrorText := StrSubstNo(Text022, CouponHeader."Barcode Mask", CouponCode);
            exit;
        end;

        ErrorText := CheckBarcodeMask(CouponHeader."Barcode Mask", CouponHeader."Coupon Reference No.", CouponHeader."Coupon Issuer",
          CouponHeader."First Valid Date Formula", CouponHeader."Last Valid Date Formula",
          CouponHeader."Barcode Element 1".AsInteger(), CouponHeader."Barcode Element 2".AsInteger(),
          CouponHeader."Barcode Element 3".AsInteger(), CouponHeader."Barcode Element 4".AsInteger(), CouponHeader."Barcode Element 5".AsInteger(),
          CouponHeader."Barcode Element 6".AsInteger(), CouponHeader."Barcode Element 7".AsInteger(), CouponHeader."Barcode Element 8".AsInteger());
        if ErrorText <> '' then
            exit;

        CouponEntry.Reset();
        CouponEntry.SetFilter("Store No.", '%1', '');
        CouponEntry.SetFilter("POS Terminal No.", '%1', '');
        CouponEntry.SetRange("Transaction No.", 0);
        CouponEntry.SetRange("Coupon Code", CouponCode);
        if CouponEntry.FindLast() then
            LastEntryNo := CouponEntry."Line No."
        else
            LastEntryNo := 0;
        Clear(CouponEntry);
        CouponEntry."Coupon Code" := CouponCode;
        CouponEntry."Line No." := LastEntryNo + 1;
        CouponEntry."Coupon Reference No." := CouponHeader."Coupon Reference No.";
        CouponEntry."Issue Date" := Today;
        CouponEntry."Issued by User" := UserId;
        CouponEntry.Status := CouponEntry.Status::Open;
        CouponEntry."Coupon Function" := CouponEntry."Coupon Function"::Issue;
        CouponEntry."Discount Type" := CouponHeader."Discount Type";

        if CouponHeader."Calculation Type" = CouponHeader."Calculation Type"::"Triggers Offer" then
            CouponEntry."Value Type" := CouponEntry."Value Type"::Triggering
        else
            CouponEntry."Value Type" := CouponHeader.Handling;

        CouponEntry.Value := CouponHeader.Value;
        if CpnAmt <> 0 then begin
            CouponEntry."Discount Type" := CouponHeader."Discount Type"::"Discount Amount";
            CouponEntry.Value := CpnAmt;
        end;
        CouponEntry."G/L Status" := CouponEntry."G/L Status"::" ";
        CouponEntry."Coupon No." := Format(CouponEntry."Line No.");
        CouponEntry."Member Account No." := MemberAccountNo;
        CouponEntry."FBP Ledger Entry No." := FBPLedgerEntryNo;
        CouponEntry."Sequence No." := SequenceNumber;

        CouponEntry.Barcode := CreateCouponBarcode(CouponHeader, SequenceNumber, ErrorText);
        if Format(CouponHeader."First Valid Date Formula") <> '' then
            CouponEntry."First Valid Date" := CalcDate(CouponHeader."First Valid Date Formula", CouponEntry."Issue Date");
        if Format(CouponHeader."Last Valid Date Formula") <> '' then
            CouponEntry."Last Valid Date" := CalcDate(CouponHeader."Last Valid Date Formula", CouponEntry."Issue Date");

        CouponEntry.Insert(true);
    end;

    internal procedure IsHeaderCodeRedemption(CouponHeader: Record "LSC Coupon Header"; BarcodeNo: Code[22]): Boolean
    begin
        exit(BarcodeNo = CouponHeader.Code);
    end;

    internal procedure ReturnCouponHeader(CouponBarcode: Code[22]; POSTerminalNo: Code[10]; var CouponHeader: Record "LSC Coupon Header"; var CouponEntry: Record "LSC Coupon Entry"; var ErrorMsg: Text[250])
    begin
        ReturnCouponHeader(CouponBarcode, POSTerminalNo, CouponHeader, CouponEntry, ErrorMsg, true);
    end;

    internal procedure ReturnCouponHeader(CouponBarcode: Code[22]; POSTerminalNo: Code[10]; var CouponHeader: Record "LSC Coupon Header"; var CouponEntry: Record "LSC Coupon Entry"; var ErrorMsg: Text[250]; ReserveCoupon: Boolean)
    var
        BarcodeMask: Record "LSC Barcode Mask";
        BarcodeMaskSegment: Record "LSC Barcode Mask Segment";
        POSFunctionalityProfile: Record "LSC POS Func. Profile";
        CouponEntryTEMP: Record "LSC Coupon Entry" temporary;
        SerialCouponTemp: Record "LSC Coupon Entry" temporary;
        GetAndReserveSerialCouponUtils: Codeunit LSCGetReserveSerialCpnUtils;
        POSSESSION: Codeunit "LSC POS Session";
        SendSerialCouponUtils: Codeunit LSCSendSerialCouponUtils;
        EANLicenseNo: Text;
        WSErrorText: Text[1024];
        ResponseCode: Code[30];
        BarcValue: Decimal;
        Ix: Integer;
        NoOfMaskCandidates: Integer;
        CouponRefStart: Integer;
        CouponRefEnd: Integer;
        NoOfCouponEntriesWithThisBarc: Integer;
        SegmentStart: Integer;
        EANLicenseNoStart: Integer;
        EANLicenseNoLen: Integer;
        IsHandled: Boolean;
    begin
        OnBeforeReturnCouponHeader(CouponBarcode, POSTerminalNo, CouponHeader, CouponEntry, ErrorMsg, IsHandled);
        if IsHandled then
            exit;

        Clear(CouponHeader);
        Clear(CouponEntry);
        Clear(ErrorMsg);
        if CouponBarcode = '' then
            exit;

        if POSTerminalNo = '' then
            POSTerminalNo := POSSESSION.TerminalNo();

        if StrLen(CouponBarcode) <= MaxStrLen(CouponHeader.Code) then
            if CouponHeader.Get(CouponBarcode) then begin
                OnAfterGetCouponHeader_ReturnCouponHeader(CouponHeader, CouponEntry, ErrorMsg, IsHandled);
                if IsHandled then
                    exit;

                if CouponHeader."Coupon ID Method" = CouponHeader."Coupon ID Method"::"Serial No." then begin
                    Clear(CouponHeader);
                    Clear(CouponEntry);
                    exit;
                end;

                // The input is the Coupon Header's own Code. Look up the coupon's outstanding
                // issued entry (Coupon Entries always carry a Barcode of their own, so this path
                // is only used to identify the coupon, not disambiguate between several) before
                // falling back to the coupon header's flat defaults.
                CouponEntry.Reset();
                CouponEntry.SetCurrentKey("Coupon Code", "Line No.");
                CouponEntry.SetRange("Coupon Code", CouponHeader.Code);
                CouponEntry.SetRange(Status, CouponEntry.Status::Open);
                CouponEntry.SetRange("Coupon Function", CouponEntry."Coupon Function"::Issue);
                if CouponEntry.FindFirst() then
                    exit;

                CouponEntry.Reset();
                CouponEntry."Discount Type" := CouponHeader."Discount Type";
                CouponEntry.Value := CouponHeader.Value;
                exit;
            end;

        if StrLen(CouponBarcode) <= MaxStrLen(CouponEntry.Barcode) then begin
            CouponEntry.Reset();
            CouponEntry.SetCurrentKey(Barcode);
            CouponEntry.SetRange(Barcode, CouponBarcode);
            NoOfCouponEntriesWithThisBarc := CouponEntry.Count;
            if NoOfCouponEntriesWithThisBarc > 0 then
                if CouponEntry.FindFirst() then begin
                    CouponEntry.SetFilter("Coupon Code", '%1', CouponEntry."Coupon Code");
                    if CouponEntry.Count = NoOfCouponEntriesWithThisBarc then
                        if CouponHeader.Get(CouponEntry."Coupon Code") then begin
                            OnAfterGetCouponHeader_ReturnCouponHeader(CouponHeader, CouponEntry, ErrorMsg, IsHandled);
                            if IsHandled then
                                exit;
                            if CouponHeader."Coupon ID Method" = CouponHeader."Coupon ID Method"::"Serial No." then begin
                                if not ReserveCoupon then begin
                                    GetSerialCouponNoReserve(CouponHeader, CouponBarcode, POSTerminalNo, CouponEntry, ErrorMsg);
                                    exit;
                                end;
                                CouponEntryTEMP.Reset();
                                CouponEntryTEMP.DeleteAll();
                                if not POSFunctionalityProfile.Get(POSSESSION.FunctionalityProfileID()) then
                                    Clear(POSFunctionalityProfile);
                                GetAndReserveSerialCouponUtils.SetPosFunctionalityProfile(POSFunctionalityProfile."Profile ID");
                                GetAndReserveSerialCouponUtils.SendRequest(CouponHeader.Code, CouponBarcode, POSTerminalNo, ResponseCode, WSErrorText, CouponEntryTEMP);

                                if WSErrorText <> '' then begin
                                    ErrorMsg := WSErrorText;
                                    exit;
                                end;
                                CouponEntryTEMP.Reset();
                                if CouponEntryTEMP.Count = 1 then begin
                                    CouponEntryTEMP.FindFirst();
                                    if (CouponEntryTEMP."Reserved by POS Terminal No." = '') or (CouponEntryTEMP."Reserved by POS Terminal No." = POSTerminalNo) or (CouponEntryTEMP."Date Reserved on POS" < Today)
                                    then begin
                                        if not CouponEntry.Get(CouponEntryTEMP."Store No.", CouponEntryTEMP."POS Terminal No.", CouponEntryTEMP."Transaction No.", CouponEntryTEMP."Coupon Code", CouponEntryTEMP."Line No.")
                                        then begin
                                            CouponEntry := CouponEntryTEMP;
                                            CouponEntry."Reserved by POS Terminal No." := POSTerminalNo;
                                            CouponEntry."Date Reserved on POS" := Today;
                                            CouponEntry.Insert();
                                        end
                                        else begin
                                            CouponEntry.TransferFields(CouponEntryTEMP);
                                            CouponEntry."Reserved by POS Terminal No." := POSTerminalNo;
                                            CouponEntry."Date Reserved on POS" := Today;
                                            CouponEntry.Modify();
                                        end;
                                        CouponEntry.SetRecFilter();
                                        // Only push the reservation back to HQ when it actually changed. GetAndReserveSerialCoupon
                                        // already reserved the entry at HQ when it was unreserved, so re-sending the identical
                                        // reservation is a redundant web-service call (LSC-84633). Still send when this terminal is
                                        // taking over a stale reservation or one held by another terminal.
                                        if (CouponEntryTEMP."Reserved by POS Terminal No." <> POSTerminalNo) or (CouponEntryTEMP."Date Reserved on POS" <> Today) then begin
                                            SerialCouponTemp.Init();
                                            SerialCouponTemp := CouponEntry;
                                            SerialCouponTemp.Insert();
                                            SendSerialCouponUtils.SetPosFunctionalityProfile(POSFunctionalityProfile."Profile ID");
                                            SendSerialCouponUtils.SendRequest(false, SerialCouponTemp, ResponseCode, ErrorMsg);
                                        end;

                                        exit;
                                    end
                                    else begin
                                        ErrorMsg := StrSubstNo(Text048, CouponHeader.Code, CouponHeader.Description, CouponBarcode,
                                          CouponEntryTEMP."Reserved by POS Terminal No.");
                                        exit;
                                    end;
                                end;
                                if CouponEntryTEMP.Count > 1 then
                                    ErrorMsg := StrSubstNo(Text046, CouponHeader.Code, CouponHeader.Description, CouponBarcode)
                                else
                                    ErrorMsg := StrSubstNo(Text047, CouponHeader.Code, CouponHeader.Description, CouponBarcode);
                                Clear(CouponHeader);
                                Clear(CouponEntry);
                                exit;
                            end
                            else begin
                                // CouponEntry is a real persisted entry, found by its own Barcode
                                // above. Only let the barcode-decoded value override it when the
                                // Barcode Mask actually encodes a Discount Amount/% element -
                                // ReturnValueFromBarc returns 0 when it does not, and zeroing here
                                // silently discarded the entry's own per-instance Value.
                                BarcValue := ReturnValueFromBarc(CouponHeader, CouponBarcode);
                                if BarcValue <> 0 then
                                    CouponEntry.Value := BarcValue;
                                exit;
                            end;
                        end;
                end;
            Clear(CouponHeader);
            Clear(CouponEntry);
        end;

        OnReturnCouponHeaderBeforeCheckBarcodeMask(CouponBarcode, POSTerminalNo, CouponHeader, CouponEntry, ErrorMsg, IsHandled);
        if IsHandled then
            exit;

        BarcodeMask.Reset();
        BarcodeMask.SetCurrentKey(Mask);
        BarcodeMask.SetRange(Type, BarcodeMask.Type::Coupon);
        for Ix := 1 to StrLen(CouponBarcode) do begin
            BarcodeMask.SetFilter(Mask, CopyStr(CouponBarcode, 1, Ix) + '*');
            NoOfMaskCandidates := BarcodeMask.Count;
            if NoOfMaskCandidates = 1 then begin
                BarcodeMask.FindFirst();
                if CopyStr(CouponBarcode, 1, StrLen(BarcodeMask.Prefix)) <> BarcodeMask.Prefix then
                    exit;
                BarcodeMaskSegment.Reset();
                BarcodeMaskSegment.SetRange("Mask Entry No.", BarcodeMask."Entry No.");
                CouponRefStart := StrLen(BarcodeMask.Prefix) + 1;
                CouponRefEnd := -1;
                if BarcodeMaskSegment.FindSet() then
                    repeat
                        if BarcodeMaskSegment.Type = BarcodeMaskSegment.Type::"Coupon reference" then
                            CouponRefEnd := CouponRefStart + BarcodeMaskSegment.Length - 1
                        else
                            CouponRefStart := CouponRefStart + BarcodeMaskSegment.Length;
                    until (BarcodeMaskSegment.Next() = 0) or (CouponRefEnd > 0);
                if CouponRefEnd = -1 then
                    exit;
                CouponHeader.SetCurrentKey("Coupon Issuer", "Coupon Reference No.");
                CouponHeader.SetRange("Coupon Reference No.", CopyStr(CouponBarcode, CouponRefStart, CouponRefEnd - CouponRefStart + 1));
                if CouponHeader.FindFirst() then begin
                    OnAfterGetCouponHeader_ReturnCouponHeader(CouponHeader, CouponEntry, ErrorMsg, IsHandled);
                    if IsHandled then
                        exit;
                    if CouponHeader.Count = 1 then begin
                        clear(EANLicenseNoStart);
                        clear(BarcodeMaskSegment);
                        BarcodeMaskSegment.SetRange("Mask Entry No.", BarcodeMask."Entry No.");
                        if BarcodeMaskSegment.FindSet() then begin
                            SegmentStart := StrLen(BarcodeMask.Prefix) + 1;
                            repeat
                                if BarcodeMaskSegment.Type = BarcodeMaskSegment.Type::"EAN License No." then begin
                                    EANLicenseNoStart := SegmentStart;
                                    EANLicenseNoLen := BarcodeMaskSegment.Length;
                                end else
                                    SegmentStart += BarcodeMaskSegment.Length;
                            until (BarcodeMaskSegment.Next() = 0) or (EANLicenseNoStart > 0);
                        end;
                        if (EANLicenseNoStart > 0) then begin
                            if (BarcodeMaskSegment.Length > 0) then
                                EANLicenseNo := CopyStr(CouponBarcode, EANLicenseNoStart, EANLicenseNoLen);
                            if EANLicenseNo <> CouponHeader."Coupon Issuer" then begin
                                Clear(CouponHeader);
                                Clear(CouponEntry);
                                exit;
                            end;
                        end;
                    end;
                    if CouponHeader."Coupon ID Method" = CouponHeader."Coupon ID Method"::"Serial No." then begin
                        if not ReserveCoupon then begin
                            GetSerialCouponNoReserve(CouponHeader, CouponBarcode, POSTerminalNo, CouponEntry, ErrorMsg);
                            exit;
                        end;
                        CouponEntryTEMP.Reset();
                        CouponEntryTEMP.DeleteAll();
                        if not POSFunctionalityProfile.Get(POSSESSION.FunctionalityProfileID()) then
                            Clear(POSFunctionalityProfile);
                        GetAndReserveSerialCouponUtils.SetPosFunctionalityProfile(POSFunctionalityProfile."Profile ID");
                        GetAndReserveSerialCouponUtils.SendRequest(CouponHeader.Code, CouponBarcode, POSTerminalNo, ResponseCode, WSErrorText, CouponEntryTEMP);

                        CouponEntryTEMP.Reset();
                        if CouponEntryTEMP.Count = 1 then begin
                            CouponEntryTEMP.FindFirst();
                            if (CouponEntryTEMP."Reserved by POS Terminal No." = '') or (CouponEntryTEMP."Reserved by POS Terminal No." = POSTerminalNo) or (CouponEntryTEMP."Date Reserved on POS" < Today)
                            then begin
                                if not CouponEntry.Get(CouponEntryTEMP."Store No.", CouponEntryTEMP."POS Terminal No.", CouponEntryTEMP."Transaction No.", CouponEntryTEMP."Coupon Code", CouponEntryTEMP."Line No.")
                                then begin
                                    CouponEntry := CouponEntryTEMP;
                                    CouponEntry."Reserved by POS Terminal No." := POSTerminalNo;
                                    CouponEntry."Date Reserved on POS" := Today;
                                    CouponEntry.Insert();
                                end
                                else begin
                                    CouponEntry.TransferFields(CouponEntryTEMP);
                                    CouponEntry."Reserved by POS Terminal No." := POSTerminalNo;
                                    CouponEntry."Date Reserved on POS" := Today;
                                    CouponEntry.Modify();
                                end;
                                CouponEntry.SetRecFilter();
                                // Only push the reservation back to HQ when it actually changed. GetAndReserveSerialCoupon
                                // already reserved the entry at HQ when it was unreserved, so re-sending the identical
                                // reservation is a redundant web-service call (LSC-84633). Still send when this terminal is
                                // taking over a stale reservation or one held by another terminal.
                                if (CouponEntryTEMP."Reserved by POS Terminal No." <> POSTerminalNo) or (CouponEntryTEMP."Date Reserved on POS" <> Today) then begin
                                    SerialCouponTemp.Init();
                                    SerialCouponTemp := CouponEntry;
                                    SerialCouponTemp.Insert();
                                    SendSerialCouponUtils.SetPosFunctionalityProfile(POSFunctionalityProfile."Profile ID");
                                    SendSerialCouponUtils.SendRequest(false, SerialCouponTemp, ResponseCode, ErrorMsg);
                                end;
                                exit;
                            end
                            else begin
                                ErrorMsg := StrSubstNo(Text048, CouponHeader.Code, CouponHeader.Description, CouponBarcode,
                                  CouponEntryTEMP."Reserved by POS Terminal No.");
                                exit;
                            end;
                        end;
                        if CouponEntryTEMP.Count > 1 then
                            ErrorMsg := StrSubstNo(Text046, CouponHeader.Code, CouponHeader.Description, CouponBarcode)
                        else
                            ErrorMsg := StrSubstNo(Text047, CouponHeader.Code, CouponHeader.Description, CouponBarcode);
                        Clear(CouponHeader);
                        Clear(CouponEntry);
                        exit;
                    end;
                    if CouponHeader.Status = "LSC Toggle Status"::Disabled then
                        exit;
                    if CouponHeader.Count = 1 then begin
                        CouponEntry.Reset();
                        CouponEntry.SetCurrentKey("Coupon Code", Barcode);
                        CouponEntry.SetRange("Coupon Code", CouponHeader.Code);
                        CouponEntry.SetRange(Barcode, CouponBarcode);
                        if not CouponEntry.FindFirst() then begin
                            CouponEntry."Discount Type" := CouponHeader."Discount Type";
                            CouponEntry."Value Type" := CouponHeader.Handling;
                            CouponEntry.Value := CouponHeader.Value;
                            if (CouponHeader."Discount Type" = CouponHeader."Discount Type"::"Discount Amount") and
                               ((CouponHeader."Barcode Element 1" = CouponHeader."Barcode Element 1"::"Discount Amount") or
                               (CouponHeader."Barcode Element 2" = CouponHeader."Barcode Element 2"::"Discount Amount") or
                               (CouponHeader."Barcode Element 3" = CouponHeader."Barcode Element 3"::"Discount Amount") or
                               (CouponHeader."Barcode Element 4" = CouponHeader."Barcode Element 4"::"Discount Amount") or
                               (CouponHeader."Barcode Element 5" = CouponHeader."Barcode Element 5"::"Discount Amount") or
                               (CouponHeader."Barcode Element 6" = CouponHeader."Barcode Element 6"::"Discount Amount") or
                               (CouponHeader."Barcode Element 7" = CouponHeader."Barcode Element 7"::"Discount Amount") or
                               (CouponHeader."Barcode Element 8" = CouponHeader."Barcode Element 8"::"Discount Amount"))
                            then
                                CouponEntry.Value := ReturnValueFromBarc(CouponHeader, CouponBarcode);
                            if (CouponHeader."Discount Type" = CouponHeader."Discount Type"::"Discount %") and
                               ((CouponHeader."Barcode Element 1" = CouponHeader."Barcode Element 1"::"Discount %") or
                               (CouponHeader."Barcode Element 2" = CouponHeader."Barcode Element 2"::"Discount %") or
                               (CouponHeader."Barcode Element 3" = CouponHeader."Barcode Element 3"::"Discount %") or
                               (CouponHeader."Barcode Element 4" = CouponHeader."Barcode Element 4"::"Discount %") or
                               (CouponHeader."Barcode Element 5" = CouponHeader."Barcode Element 5"::"Discount %") or
                               (CouponHeader."Barcode Element 6" = CouponHeader."Barcode Element 6"::"Discount %") or
                               (CouponHeader."Barcode Element 7" = CouponHeader."Barcode Element 7"::"Discount %") or
                               (CouponHeader."Barcode Element 8" = CouponHeader."Barcode Element 8"::"Discount %"))
                            then
                                CouponEntry.Value := ReturnValueFromBarc(CouponHeader, CouponBarcode);
                        end;
                        exit;
                    end;
                end;
                Clear(CouponHeader);
                exit;
            end else
                if NoOfMaskCandidates = 0 then
                    exit;
        end;
    end;

    local procedure GetSerialCouponNoReserve(var CouponHeader: Record "LSC Coupon Header"; CouponBarcode: Code[22]; POSTerminalNo: Code[10]; var CouponEntry: Record "LSC Coupon Entry"; var ErrorMsg: Text[250])
    var
        SerialCouponEntry: Record "LSC Coupon Entry";
        NoOfEntries: Integer;
    begin
        SerialCouponEntry.SetCurrentKey("Coupon Code", Barcode, Status);
        SerialCouponEntry.SetRange("Coupon Code", CouponHeader.Code);
        SerialCouponEntry.SetRange(Barcode, CouponBarcode);
        NoOfEntries := SerialCouponEntry.Count();

        if NoOfEntries = 1 then begin
            SerialCouponEntry.FindFirst();
            if (SerialCouponEntry."Reserved by POS Terminal No." = '') or (SerialCouponEntry."Reserved by POS Terminal No." = POSTerminalNo) or (SerialCouponEntry."Date Reserved on POS" < Today) then
                CouponEntry := SerialCouponEntry
            else
                ErrorMsg := StrSubstNo(Text048, CouponHeader.Code, CouponHeader.Description, CouponBarcode, SerialCouponEntry."Reserved by POS Terminal No.");
            exit;
        end;

        if NoOfEntries > 1 then
            ErrorMsg := StrSubstNo(Text046, CouponHeader.Code, CouponHeader.Description, CouponBarcode)
        else
            ErrorMsg := StrSubstNo(Text047, CouponHeader.Code, CouponHeader.Description, CouponBarcode);
        Clear(CouponHeader);
        Clear(CouponEntry);
    end;

    internal procedure IsCouponValid(BarcodeNo: Code[22]; MemberCardNo: Text[100]; var CouponHeader: Record "LSC Coupon Header"; var ErrorMsg: Text[250]; LastPOSTransLine: Record "LSC POS Trans. Line"; var CouponEntryIn: Record "LSC Coupon Entry"; StoreNo: Code[10]; var TransactionContext: Record "LSC POS Transaction Context"): Boolean
    var
        CouponCodeNextItem: Code[22];
        Result: Boolean;
    begin
        CouponCodeNextItem := TransactionContext.GetCouponCodeNextItem();
        Result := IsCouponValid(BarcodeNo, MemberCardNo, CouponHeader, ErrorMsg, LastPOSTransLine, CouponCodeNextItem, CouponEntryIn, StoreNo);
        TransactionContext.SetCouponCodeNextItem(CouponCodeNextItem);
        exit(Result);
    end;

    internal procedure IsCouponValid(BarcodeNo: Code[22]; MemberCardNo: Text[100]; var CouponHeader: Record "LSC Coupon Header"; var ErrorMsg: Text[250]; LastPOSTransLine: Record "LSC POS Trans. Line"; var CouponCodeNextItem: Code[22]; var CouponEntryIn: Record "LSC Coupon Entry"; StoreNo: Code[10]): Boolean
    begin
        exit(IsCouponValid(BarcodeNo, MemberCardNo, CouponHeader, ErrorMsg, LastPOSTransLine, CouponCodeNextItem, CouponEntryIn, StoreNo, true));
    end;

    internal procedure IsCouponValid(BarcodeNo: Code[22]; MemberCardNo: Text[100]; var CouponHeader: Record "LSC Coupon Header"; var ErrorMsg: Text[250]; LastPOSTransLine: Record "LSC POS Trans. Line"; var CouponCodeNextItem: Code[22]; var CouponEntryIn: Record "LSC Coupon Entry"; StoreNo: Code[10]; ReserveCoupon: Boolean): Boolean
    var
        CouponEntry: Record "LSC Coupon Entry";
        CouponEntry2: Record "LSC Coupon Entry";
        POSTransaction: Record "LSC POS Transaction";
        POSTransLine: Record "LSC POS Trans. Line";
        Item: Record Item;
        CouponHeaderAffects: Enum "LSC Coupon Header Affects";
        POSTransactionCodeunit: Codeunit "LSC POS Transaction";
        MessageTxt: Text[250];
        Result: Boolean;
        IsHandled: Boolean;
        Text030: Label 'Coupon Barcode No. not filled out.';
        Text038: Label 'Coupon only valid for next/last item line. Item not found.';
        Text044: Label 'Coupon %1 %2 can only be used when a barcode is scanned. Please scan or enter the Coupon Barcode.';
        Text045: Label 'Coupon %1 %2 has the %3 = %4, but Coupon %5 has already been used.';
        Text049: Label 'Coupon %1 %2 %3 has already been scanned.';
    begin
        ErrorMsg := '';
        Clear(CouponHeader);
        if BarcodeNo = '' then begin
            ErrorMsg := Text030;
            exit(false);
        end;

        MessageTxt := '';
        ReturnCouponHeader(BarcodeNo, LastPOSTransLine."POS Terminal No.", CouponHeader, CouponEntry, MessageTxt, ReserveCoupon);
        if (MessageTxt = '') and (CouponHeader."Coupon ID Method" = CouponHeader."Coupon ID Method"::"Serial No.") and (BarcodeNo <> '') then begin
            POSTransLine.Reset();
            POSTransLine.SetCurrentKey("Receipt No.", "Entry Type", "Entry Status");
            POSTransLine.SetRange("Receipt No.", LastPOSTransLine."Receipt No.");
            if CouponHeader.Handling = CouponHeader.Handling::Discount then
                POSTransLine.SetRange("Entry Type", POSTransLine."Entry Type"::Coupon)
            else
                POSTransLine.SetRange("Entry Type", POSTransLine."Entry Type"::Payment);
            POSTransLine.SetRange("Entry Status", POSTransLine."Entry Status"::" ");
            POSTransLine.SetRange("Coupon Barcode No.", BarcodeNo);
            if not POSTransLine.IsEmpty() then
                MessageTxt := StrSubstNo(Text049, CouponHeader.Code, CouponHeader.Description, BarcodeNo);
        end;
        if MessageTxt <> '' then begin
            ErrorMsg := MessageTxt;
            exit(false);
        end;
        CouponEntryIn := CouponEntry;

        if CouponHeader.Code = '' then
            exit(false);

        if not POSTransaction.Get(POSTransactionCodeunit.GetReceiptNo()) then
            if CouponHeader.Affects = CouponHeaderAffects::"Last Item Line" then begin
                ErrorMsg := Text038;
                exit(false);
            end;

        OnIsCouponValidOnBeforeValidateCouponHeader(CouponHeader, POSTransaction, ErrorMsg, Result, IsHandled);
        if IsHandled then
            exit(Result);

        if not ValidateCouponHeader(CouponHeader, BarcodeNo, StoreNo, true, ErrorMsg, CouponEntry) then
            exit(false);

        if not ValidateCouponEntry(CouponHeader, CouponEntry, BarcodeNo, ErrorMsg) then begin
            if Expired(CouponEntry."Last Valid Date") then begin
                CouponEntry.Status := CouponEntry.Status::Expired;
                CouponEntry.Modify(true);
            end;
            exit(false);
        end;

        IsHandled := false;
        OnBeforeCheckCouponErrorOnIsCouponValid(CouponHeader, CouponEntry, POSTransaction, BarcodeNo, MemberCardNo, LastPOSTransLine, ErrorMsg, Result, IsHandled);
        if IsHandled then
            exit(Result);

        if (CouponHeader."Entry Validation" = CouponHeader."Entry Validation"::"Apply to Entry") or (CouponHeader."Coupon ID Method" = CouponHeader."Coupon ID Method"::"Serial No.") then begin
            if BarcodeNo = CouponHeader.Code then begin
                ErrorMsg := StrSubstNo(Text044, BarcodeNo, CouponHeader.Description);
                exit(false);
            end;
            CouponEntry2.Reset();
            CouponEntry2.SetCurrentKey("Coupon Code", Barcode, Status);
            CouponEntry2.SetRange("Coupon Code", CouponHeader.Code);
            CouponEntry2.SetRange(Barcode, BarcodeNo);
            CouponEntry2.SetRange(Status, CouponEntry2.Status::Open);
            CouponEntry2.SetRange("Coupon Function", CouponEntry2."Coupon Function"::Issue);
            if CouponEntry2.IsEmpty() then begin
                ErrorMsg := StrSubstNo(Text045, CouponHeader.Code, CouponHeader.Description,
                  CouponHeader.FieldCaption("Entry Validation"), CouponHeader."Entry Validation", BarcodeNo);
                exit(false);
            end;
        end else
            if (CouponHeader."Entry Validation" <> CouponHeader."Entry Validation"::"Not Found & Create") and
               not IsHeaderCodeRedemption(CouponHeader, BarcodeNo) and
               ((CouponHeader."Barcode Element 1" in [CouponHeader."Barcode Element 1"::"Sequence No.", CouponHeader."Barcode Element 1"::"Number Series"]) or
                (CouponHeader."Barcode Element 2" in [CouponHeader."Barcode Element 2"::"Sequence No.", CouponHeader."Barcode Element 2"::"Number Series"]) or
                (CouponHeader."Barcode Element 3" in [CouponHeader."Barcode Element 3"::"Sequence No.", CouponHeader."Barcode Element 3"::"Number Series"]) or
                (CouponHeader."Barcode Element 4" in [CouponHeader."Barcode Element 4"::"Sequence No.", CouponHeader."Barcode Element 4"::"Number Series"]) or
                (CouponHeader."Barcode Element 5" in [CouponHeader."Barcode Element 5"::"Sequence No.", CouponHeader."Barcode Element 5"::"Number Series"]) or
                (CouponHeader."Barcode Element 6" in [CouponHeader."Barcode Element 6"::"Sequence No.", CouponHeader."Barcode Element 6"::"Number Series"]) or
                (CouponHeader."Barcode Element 7" in [CouponHeader."Barcode Element 7"::"Sequence No.", CouponHeader."Barcode Element 7"::"Number Series"]) or
                (CouponHeader."Barcode Element 8" in [CouponHeader."Barcode Element 8"::"Sequence No.", CouponHeader."Barcode Element 8"::"Number Series"]))
            then begin
                CouponEntry2.Reset();
                CouponEntry2.SetCurrentKey("Coupon Code", Barcode, Status);
                CouponEntry2.SetRange("Coupon Code", CouponHeader.Code);
                CouponEntry2.SetRange(Barcode, BarcodeNo);
                CouponEntry2.SetRange(Status, CouponEntry2.Status::Open);
                CouponEntry2.SetRange("Coupon Function", CouponEntry2."Coupon Function"::Issue);
                if CouponEntry2.IsEmpty() then begin
                    ErrorMsg := StrSubstNo(CouponIsUsed, CouponHeader.Code, CouponHeader.Description, BarcodeNo);
                    exit(false);
                end;
            end;

        if CouponHeader."Entry Validation" = CouponHeader."Entry Validation"::"Not Found & Create" then begin
            if BarcodeNo = CouponHeader.Code then begin
                ErrorMsg := StrSubstNo(Text044, BarcodeNo, CouponHeader.Description);
                exit(false);
            end;
            CouponEntry2.Reset();
            CouponEntry2.SetCurrentKey("Coupon Code", Barcode, Status);
            CouponEntry2.SetRange("Coupon Code", CouponHeader.Code);
            CouponEntry2.SetRange(Barcode, BarcodeNo);
            if CouponEntry2.FindFirst() then begin
                ErrorMsg := StrSubstNo(Text045, CouponHeader.Code, CouponHeader.Description,
                  CouponHeader.FieldCaption("Entry Validation"), CouponHeader."Entry Validation", BarcodeNo);
                exit(false);
            end;
        end;

        if not CouponIsValidForMember(BarcodeNo, CouponHeader, MemberCardNo, ErrorMsg) then
            exit(false);

        if CouponHeader.Affects = CouponHeaderAffects::"Last Item Line" then begin
            if not Item.Get(LastPOSTransLine.Number) then
                Clear(Item);
            if (LastPOSTransLine."Entry Type" <> LastPOSTransLine."Entry Type"::Item) or (LastPOSTransLine.Number = '') then begin
                ErrorMsg := Text038;
                exit(false);
            end;
            if not IsCouponValidForItemLine(CouponHeader, LastPOSTransLine) then begin
                ErrorMsg := Text038;
                exit(false);
            end;
            ErrorMsg := '';
            exit(true);
        end;

        if CouponHeader.Affects = CouponHeaderAffects::"Next Item Line" then
            if CouponCodeNextItem = '' then begin
                ErrorMsg := '';
                CouponCodeNextItem := BarcodeNo;
                exit(false);
            end else begin
                CouponCodeNextItem := '';
                exit(true);
            end;

        exit(true);
    end;

    internal procedure IsCouponValidForItemLine(CouponHeader: Record "LSC Coupon Header"; ItemPOSTransLine: Record "LSC POS Trans. Line"): Boolean
    var
        CouponLine: Record "LSC Coupon Line";
        ItemVariantRegistration: Record "LSC Item Variant Registration";
        Item: Record Item;
        ItemSpecialGroupLink: Record "LSC Item/Special Group Link";
        SelectionCandidateType: Integer;
        iType: Integer;
        SelectionCandidate, IsHandled : Boolean;
    begin
        CouponLine.Reset();
        CouponLine.SetRange("Coupon Code", CouponHeader.Code);
        CouponLine.SetRange("List Type", CouponLine."List Type"::Use);
        CouponLine.SetRange(Exclude, false);
        SelectionCandidate := false;
        SelectionCandidateType := 0;
        for iType := CouponLine.Type::Item.AsInteger() to CouponLine.Type::All.AsInteger() do begin
            CouponLine.SetRange(Type, iType);
            if CouponLine.FindSet() then
                repeat
                    IsHandled := false;
                    OnBeforeIsCouponValidForItemLineExcludeIsFalse(CouponLine, ItemPOSTransLine, SelectionCandidate, SelectionCandidateType, IsHandled);
                    if not IsHandled then
                        case CouponLine.Type of
                            CouponLine.Type::Item:
                                if CouponLine."No." <> '' then begin
                                    if (CouponLine."Variant Type" = CouponLine."Variant Type"::" ") and
                                        (ItemPOSTransLine.Number = CouponLine."No.")
                                    then begin
                                        SelectionCandidate := true;
                                        SelectionCandidateType := CouponLine.Type.AsInteger();
                                    end;
                                    if CouponLine."Variant Type" = CouponLine."Variant Type"::Variant then
                                        if (ItemPOSTransLine.Number = CouponLine."No.") and
                                            (ItemPOSTransLine."Variant Code" = CouponLine."Variant or Dim 1 Code")
                                        then begin
                                            SelectionCandidate := true;
                                            SelectionCandidateType := CouponLine.Type.AsInteger();
                                        end;
                                    if CouponLine."Variant Type" = CouponLine."Variant Type"::"Dimension 1" then begin
                                        ItemVariantRegistration.Reset();
                                        ItemVariantRegistration.SetCurrentKey("Item No.", "Variant Dimension 1");
                                        ItemVariantRegistration.SetRange("Item No.", CouponLine."No.");
                                        ItemVariantRegistration.SetRange("Variant Dimension 1", CouponLine."Variant or Dim 1 Code");
                                        ItemVariantRegistration.SetFilter(Variant, '%1', ItemPOSTransLine."Variant Code");
                                        if ItemVariantRegistration.FindFirst() then begin
                                            SelectionCandidate := true;
                                            SelectionCandidateType := CouponLine.Type.AsInteger();
                                        end;
                                    end;
                                end;
                            CouponLine.Type::"Product Group":
                                if CouponLine."No." <> '' then begin
                                    if not Item.Get(ItemPOSTransLine.Number) then
                                        Clear(Item);
                                    if Item."LSC Retail Product Code" = CouponLine."No." then begin
                                        SelectionCandidate := true;
                                        SelectionCandidateType := CouponLine.Type.AsInteger();
                                    end;
                                end;
                            CouponLine.Type::"Item Category":
                                if CouponLine."No." <> '' then begin
                                    if not Item.Get(ItemPOSTransLine.Number) then
                                        Clear(Item);
                                    if Item."Item Category Code" = CouponLine."No." then begin
                                        SelectionCandidate := true;
                                        SelectionCandidateType := CouponLine.Type.AsInteger();
                                    end;
                                end;
                            CouponLine.Type::"Special Group":
                                if CouponLine."No." <> '' then begin
                                    ItemSpecialGroupLink.Reset();
                                    ItemSpecialGroupLink.SetCurrentKey("Special Group Code", "Item No.");
                                    ItemSpecialGroupLink.SetRange("Special Group Code", CouponLine."No.");
                                    ItemSpecialGroupLink.SetRange("Item No.", ItemPOSTransLine.Number);
                                    if ItemSpecialGroupLink.FindFirst() then begin
                                        SelectionCandidate := true;
                                        SelectionCandidateType := CouponLine.Type.AsInteger();
                                    end;
                                end;
                            CouponLine.Type::All:
                                begin
                                    SelectionCandidate := true;
                                    SelectionCandidateType := CouponLine.Type.AsInteger();
                                end;
                            else begin
                                IsHandled := false;
                                OnAfterIsCouponValidForItemLineExcludeIsFalse(CouponLine, ItemPOSTransLine, SelectionCandidate, SelectionCandidateType, IsHandled);
                                if IsHandled then
                                    exit(false);
                            end;
                        end;
                until (CouponLine.Next() = 0) or SelectionCandidate;
        end;
        if not SelectionCandidate then
            exit(false);

        if SelectionCandidateType = CouponLine.Type::All.AsInteger() then
            exit(true);
        CouponLine.SetRange(Exclude, true);
        for iType := CouponLine.Type::Item.AsInteger() to SelectionCandidateType - 1 do begin
            CouponLine.SetRange(Type, iType);
            if CouponLine.FindSet() then
                repeat
                    IsHandled := false;
                    OnBeforeIsCouponValidForItemLineExcludeIsTrue(CouponLine, ItemPOSTransLine, IsHandled);
                    if IsHandled then
                        exit(false);
                    case CouponLine.Type of
                        CouponLine.Type::Item:
                            begin
                                if (CouponLine."Variant Type" = CouponLine."Variant Type"::" ") and
                                   (ItemPOSTransLine.Number = CouponLine."No.")
                                then
                                    exit(false);
                                if CouponLine."Variant Type" = CouponLine."Variant Type"::Variant then
                                    if (ItemPOSTransLine.Number = CouponLine."No.") and
                                       (ItemPOSTransLine."Variant Code" = CouponLine."Variant or Dim 1 Code")
                                    then
                                        exit(false);
                                if CouponLine."Variant Type" = CouponLine."Variant Type"::"Dimension 1" then begin
                                    ItemVariantRegistration.Reset();
                                    ItemVariantRegistration.SetCurrentKey("Item No.", "Variant Dimension 1");
                                    ItemVariantRegistration.SetRange("Item No.", CouponLine."No.");
                                    ItemVariantRegistration.SetRange("Variant Dimension 1", CouponLine."Variant or Dim 1 Code");
                                    ItemVariantRegistration.SetFilter(Variant, '%1', ItemPOSTransLine."Variant Code");
                                    if ItemVariantRegistration.FindFirst() then
                                        exit(false);
                                end;
                            end;
                        CouponLine.Type::"Product Group":
                            begin
                                if not Item.Get(ItemPOSTransLine.Number) then
                                    exit(false);
                                if Item."LSC Retail Product Code" = CouponLine."No." then
                                    exit(false);
                            end;
                        CouponLine.Type::"Item Category":
                            begin
                                if not Item.Get(ItemPOSTransLine.Number) then
                                    Clear(Item);
                                if Item."Item Category Code" = CouponLine."No." then
                                    exit(false);
                            end;
                        CouponLine.Type::"Special Group":
                            begin
                                ItemSpecialGroupLink.Reset();
                                ItemSpecialGroupLink.SetCurrentKey("Special Group Code", "Item No.");
                                ItemSpecialGroupLink.SetRange("Special Group Code", CouponLine."No.");
                                ItemSpecialGroupLink.SetRange("Item No.", ItemPOSTransLine.Number);
                                if ItemSpecialGroupLink.FindFirst() then
                                    exit(false);
                            end;
                        CouponLine.Type::All:
                            exit(false);
                        else
                            IsHandled := false;
                            OnAfterIsCouponValidForItemLineExcludeIsTrue(CouponLine, ItemPOSTransLine, IsHandled);
                            if IsHandled then
                                exit(false);
                    end;
                until CouponLine.Next() = 0;
        end;
        exit(true);
    end;

    internal procedure CouponsToIssueForPOSTrans(POSTransaction: Record "LSC POS Transaction"; var CouponHeaderTEMP: Record "LSC Coupon Header" temporary)
    var
        POSTransLine: Record "LSC POS Trans. Line";
        CouponLine: Record "LSC Coupon Line";
        CouponLine2: Record "LSC Coupon Line";
        CouponHeader: Record "LSC Coupon Header";
        ItemSpecialGroupLink: Record "LSC Item/Special Group Link";
        CouponEntry: Record "LSC Coupon Entry";
        ItemsInTransactionTEMP: Record Item temporary;
        ValidCouponsForItemTEMP: Record "LSC Coupon Header" temporary;
        RetailPriceUtils: Codeunit "LSC Retail Price Utils";
        ErrorTxt: Text[250];
        CouponIsValid, IsHandled : Boolean;
    begin
        OnBeforeCouponsToIssueForPOSTrans(POSTransaction, CouponHeader, CouponHeaderTEMP, IsHandled);
        if IsHandled then
            exit;

        CouponHeaderTEMP.Reset();
        CouponHeaderTEMP.DeleteAll();

        POSTransLine.Reset();
        POSTransLine.SetRange("Receipt No.", POSTransaction."Receipt No.");
        POSTransLine.SetRange("Entry Type", POSTransLine."Entry Type"::Item);
        POSTransLine.SetFilter(Number, '<>%1', '');
        POSTransLine.SetRange("Entry Status", POSTransLine."Entry Status"::" ");
        POSTransLine.SetFilter(Quantity, '>0');

        ItemsInTransactionTEMP.Reset();
        ItemsInTransactionTEMP.DeleteAll();
        if POSTransLine.FindSet() then
            repeat
                if not ItemsInTransactionTEMP.Get(POSTransLine.Number) then begin
                    Clear(ItemsInTransactionTEMP);
                    ItemsInTransactionTEMP."No." := POSTransLine.Number;
                    ItemsInTransactionTEMP."Item Category Code" := POSTransLine."Item Category Code";
                    ItemsInTransactionTEMP."LSC Retail Product Code" := POSTransLine."Retail Product Code";
                    ItemsInTransactionTEMP.Insert();
                end;
            until POSTransLine.Next() = 0;

        OnAfterInsertItemsInTransaction(POSTransaction, ItemsInTransactionTEMP);

        ItemsInTransactionTEMP.Reset();
        if ItemsInTransactionTEMP.FindSet() then
            repeat
                ValidCouponsForItemTEMP.Reset();
                ValidCouponsForItemTEMP.DeleteAll();

                CouponLine.Reset();
                CouponLine.SetCurrentKey("Coupon Type", "Coupon Header Status", "Coupon Code", "List Type", Type, "No.");
                CouponLine.SetRange("Coupon Type", CouponLine."Coupon Type"::"Return Coupon");
                CouponLine.SetRange("Coupon Header Status", "LSC Toggle Status"::Enabled);
                CouponLine.SetRange("List Type", CouponLine."List Type"::Issue);
                CouponLine.SetRange(Type, CouponLine.Type::Item);
                CouponLine.SetRange("No.", ItemsInTransactionTEMP."No.");
                if CouponLine.FindSet() then
                    repeat
                        if not CouponLine.Exclude then begin
                            CouponIsValid := false;
                            if CouponHeader.Get(CouponLine."Coupon Code") then begin
                                CouponEntry.Value := POSTransaction."Gross Amount";
                                CouponIsValid := ValidateCouponHeader(CouponHeader, '', POSTransaction."Store No.", false, ErrorTxt, CouponEntry);
                            end;

                            OnBeforeCouponsToIssueForPOSTransStoreRestriction(CouponIsValid, CouponHeader, POSTransaction);
                            if CouponIsValid then
                                LoadValidCouponsForItem(CouponHeader.Code, ValidCouponsForItemTEMP);
                        end;
                    until CouponLine.Next() = 0;

                CouponLine.Reset();
                CouponLine.SetCurrentKey("Coupon Type", "Coupon Header Status", "Coupon Code", "List Type", Type, "No.");
                CouponLine.SetRange("Coupon Type", CouponLine."Coupon Type"::"Return Coupon");
                CouponLine.SetRange("Coupon Header Status", "LSC Toggle Status"::Enabled);
                CouponLine.SetRange("List Type", CouponLine."List Type"::Issue);
                CouponLine.SetRange(Type, CouponLine.Type::"Product Group");
                CouponLine.SetRange("No.", ItemsInTransactionTEMP."LSC Retail Product Code");
                if CouponLine.FindSet() then
                    repeat
                        if not CouponLine.Exclude then begin
                            CouponIsValid := false;
                            if CouponHeader.Get(CouponLine."Coupon Code") then begin
                                CouponEntry.Value := POSTransaction."Gross Amount";
                                CouponIsValid := ValidateCouponHeader(CouponHeader, '', POSTransaction."Store No.", false, ErrorTxt, CouponEntry);
                            end;

                            OnBeforeCouponsToIssueForPOSTransStoreRestriction(CouponIsValid, CouponHeader, POSTransaction);

                            if CouponIsValid then begin
                                CouponLine2.Reset();
                                CouponLine2.SetCurrentKey("Coupon Code", "List Type", Type);
                                CouponLine2.SetRange("Coupon Code", CouponLine."Coupon Code");
                                CouponLine2.SetRange("List Type", CouponLine."List Type");
                                CouponLine2.SetRange(Type, CouponLine2.Type::Item);
                                CouponLine2.SetRange("No.", ItemsInTransactionTEMP."No.");
                                CouponLine2.SetRange(Exclude, true);
                                if not CouponLine2.FindFirst() then
                                    LoadValidCouponsForItem(CouponHeader.Code, ValidCouponsForItemTEMP);
                            end;
                        end;
                    until CouponLine.Next() = 0;

                CouponLine.Reset();
                CouponLine.SetCurrentKey("Coupon Type", "Coupon Header Status", "Coupon Code", "List Type", Type, "No.");
                CouponLine.SetRange("Coupon Type", CouponLine."Coupon Type"::"Return Coupon");
                CouponLine.SetRange("Coupon Header Status", "LSC Toggle Status"::Enabled);
                CouponLine.SetRange("List Type", CouponLine."List Type"::Issue);
                CouponLine.SetRange(Type, CouponLine.Type::"Item Category");
                CouponLine.SetRange("No.", ItemsInTransactionTEMP."Item Category Code");
                if CouponLine.FindSet() then
                    repeat
                        if not CouponLine.Exclude then begin
                            CouponIsValid := false;
                            if CouponHeader.Get(CouponLine."Coupon Code") then begin
                                CouponEntry.Value := POSTransaction."Gross Amount";
                                CouponIsValid := ValidateCouponHeader(CouponHeader, '', POSTransaction."Store No.", false, ErrorTxt, CouponEntry);
                            end;

                            OnBeforeCouponsToIssueForPOSTransStoreRestriction(CouponIsValid, CouponHeader, POSTransaction);

                            if CouponIsValid then begin
                                CouponLine2.Reset();
                                CouponLine2.SetCurrentKey("Coupon Code", "List Type", Type);
                                CouponLine2.SetRange("Coupon Code", CouponLine."Coupon Code");
                                CouponLine2.SetRange("List Type", CouponLine."List Type");
                                CouponLine2.SetRange(Type, CouponLine2.Type::"Product Group");
                                CouponLine2.SetRange("No.", ItemsInTransactionTEMP."LSC Retail Product Code");
                                CouponLine2.SetRange(Exclude, true);
                                if not CouponLine2.FindFirst() then begin
                                    CouponLine2.Reset();
                                    CouponLine2.SetCurrentKey("Coupon Code", "List Type", Type);
                                    CouponLine2.SetRange("Coupon Code", CouponLine."Coupon Code");
                                    CouponLine2.SetRange("List Type", CouponLine."List Type");
                                    CouponLine2.SetRange(Type, CouponLine2.Type::Item);
                                    CouponLine2.SetRange("No.", ItemsInTransactionTEMP."No.");
                                    CouponLine2.SetRange(Exclude, true);
                                    if not CouponLine2.FindFirst() then
                                        LoadValidCouponsForItem(CouponHeader.Code, ValidCouponsForItemTEMP);
                                end;
                            end;
                        end;
                    until CouponLine.Next() = 0;

                CouponLine.Reset();
                CouponLine.SetCurrentKey("Coupon Type", "Coupon Header Status", "Coupon Code", "List Type", Type, "No.");
                CouponLine.SetRange("Coupon Type", CouponLine."Coupon Type"::"Return Coupon");
                CouponLine.SetRange("Coupon Header Status", "LSC Toggle Status"::Enabled);
                CouponLine.SetRange("List Type", CouponLine."List Type"::Issue);
                CouponLine.SetRange(Type, CouponLine.Type::All);
                if CouponLine.FindSet() then
                    repeat
                        if not CouponLine.Exclude then begin
                            CouponIsValid := false;
                            if CouponHeader.Get(CouponLine."Coupon Code") then begin
                                CouponEntry.Value := POSTransaction."Gross Amount";
                                CouponIsValid := ValidateCouponHeader(CouponHeader, '', POSTransaction."Store No.", false, ErrorTxt, CouponEntry);
                            end;

                            OnBeforeCouponsToIssueForPOSTransStoreRestriction(CouponIsValid, CouponHeader, POSTransaction);

                            if CouponIsValid then begin
                                CouponLine2.Reset();
                                CouponLine2.SetCurrentKey("Coupon Code", "List Type", Type);
                                CouponLine2.SetRange("Coupon Code", CouponLine."Coupon Code");
                                CouponLine2.SetRange("List Type", CouponLine."List Type");
                                CouponLine2.SetRange(Type, CouponLine2.Type::"Item Category");
                                CouponLine2.SetRange("No.", ItemsInTransactionTEMP."Item Category Code");
                                CouponLine2.SetRange(Exclude, true);
                                if not CouponLine2.FindFirst() then begin
                                    CouponLine2.Reset();
                                    CouponLine2.SetCurrentKey("Coupon Code", "List Type", Type);
                                    CouponLine2.SetRange("Coupon Code", CouponLine."Coupon Code");
                                    CouponLine2.SetRange("List Type", CouponLine."List Type");
                                    CouponLine2.SetRange(Type, CouponLine2.Type::"Product Group");
                                    CouponLine2.SetRange("No.", ItemsInTransactionTEMP."LSC Retail Product Code");
                                    CouponLine2.SetRange(Exclude, true);
                                    if not CouponLine2.FindFirst() then begin
                                        CouponLine2.Reset();
                                        CouponLine2.SetCurrentKey("Coupon Code", "List Type", Type);
                                        CouponLine2.SetRange("Coupon Code", CouponLine."Coupon Code");
                                        CouponLine2.SetRange("List Type", CouponLine."List Type");
                                        CouponLine2.SetRange(Type, CouponLine2.Type::Item);
                                        CouponLine2.SetRange("No.", ItemsInTransactionTEMP."No.");
                                        CouponLine2.SetRange(Exclude, true);
                                        if not CouponLine2.FindFirst() then
                                            LoadValidCouponsForItem(CouponHeader.Code, ValidCouponsForItemTEMP);
                                    end;
                                end;
                            end;
                        end;
                    until CouponLine.Next() = 0;

                CouponLine.Reset();
                CouponLine.SetCurrentKey("Coupon Type", "Coupon Header Status", "Coupon Code", "List Type", Type, "No.");
                CouponLine.SetRange("Coupon Type", CouponLine."Coupon Type"::"Return Coupon");
                CouponLine.SetRange("Coupon Header Status", "LSC Toggle Status"::Enabled);
                CouponLine.SetRange("List Type", CouponLine."List Type"::Issue);
                CouponLine.SetRange(Type, CouponLine.Type::"Special Group");
                CouponLine.SetRange(Exclude, false);
                CouponLine.SetFilter("No.", '<>%1', '');
                if CouponLine.FindSet() then
                    repeat
                        ItemSpecialGroupLink.Reset();
                        ItemSpecialGroupLink.SetRange("Item No.", ItemsInTransactionTEMP."No.");
                        ItemSpecialGroupLink.SetRange("Special Group Code", CouponLine."No.");
                        if ItemSpecialGroupLink.FindFirst() then begin
                            CouponIsValid := false;
                            if CouponHeader.Get(CouponLine."Coupon Code") then begin
                                CouponEntry.Value := POSTransaction."Gross Amount";
                                CouponIsValid := ValidateCouponHeader(CouponHeader, '', POSTransaction."Store No.", false, ErrorTxt, CouponEntry);
                            end;

                            OnBeforeCouponsToIssueForPOSTransStoreRestriction(CouponIsValid, CouponHeader, POSTransaction);

                            if CouponIsValid then
                                LoadValidCouponsForItem(CouponHeader.Code, ValidCouponsForItemTEMP);
                        end;
                    until CouponLine.Next() = 0;

                ValidCouponsForItemTEMP.Reset();
                if ValidCouponsForItemTEMP.FindSet() then
                    repeat
                        if not CouponHeaderTEMP.Get(ValidCouponsForItemTEMP.Code) then begin
                            Clear(CouponHeaderTEMP);
                            CouponHeaderTEMP.Code := ValidCouponsForItemTEMP.Code;
                            CouponHeaderTEMP.Insert();
                        end;
                    until ValidCouponsForItemTEMP.Next() = 0;
            until ItemsInTransactionTEMP.Next() = 0;

        OnAfterCouponsToIssueForPOSTrans(POSTransaction, CouponHeader, CouponHeaderTEMP);
    end;

    internal procedure ValidateCouponHeader(var CouponHeader: Record "LSC Coupon Header"; BarcodeNo: Code[22]; StoreNo: Code[10]; CheckPriceGroup: Boolean; var ErrorMsg: Text[250]; CouponEntry: Record "LSC Coupon Entry"): Boolean
    var
        RetailPriceUtils: Codeunit "LSC Retail Price Utils";
        BOUtils: Codeunit "LSC BO Utils";
        IsHandled: Boolean;
        ReturnValue: Boolean;
        Text031: Label 'Coupon %1 is not valid (%2 %3)';
        Text040: Label 'The Coupon is not valid at this time. See the Validation Period in Coupon %1 %2.';
        Text042: Label 'Coupon %1 %2 is not valid in store %3.';
    begin
        OnBeforeValidateCouponHeader(CouponHeader, CouponEntry, IsHandled, ReturnValue, BarcodeNo, StoreNo, CheckPriceGroup, ErrorMsg);
        if IsHandled then
            exit(ReturnValue);

        if CouponHeader.Status = "LSC Toggle Status"::Disabled then begin
            ErrorMsg := StrSubstNo(Text031, BarcodeNo, CouponHeader.Code, CouponHeader.Description);
            exit(false);
        end;

        if not RetailPriceUtils.DiscValPerValid(CouponHeader."Validation Period ID", Today, Time) then begin
            ErrorMsg := StrSubstNo(Text040, CouponHeader.Code, CouponHeader.Description);
            exit(false);
        end;

        if CheckPriceGroup and (CouponHeader."Price Group" <> '') then
            if not BOUtils.PriceGroupValidInStore2(CouponHeader."Price Group", StoreNo) then begin
                ErrorMsg := StrSubstNo(Text042, CouponHeader.Code, CouponHeader.Description, StoreNo);
                exit(false);
            end;

        if (CouponHeader.Type = CouponHeader.Type::"Return Coupon") and (CouponHeader."Min Amount to Trigger Return" > 0) then
            exit(CouponEntry.Value >= CouponHeader."Min Amount to Trigger Return");

        exit(true);
    end;

    internal procedure ValidateCouponEntry(var CouponHeader: Record "LSC Coupon Header"; CouponEntry: Record "LSC Coupon Entry"; BarcodeNo: Code[22]; var ErrorMsg: Text[250]): Boolean
    var
        IsHandled: Boolean;
        ReturnValue: Boolean;
        Text032: Label 'Coupon %1 %2 is not valid until %3.';
        Text033: Label 'Coupon %1 %2 has expired. It was valid until %3.';
        Text034: Label 'Coupon %1 %2 has been cancelled.';
    begin
        OnBeforeValidateCouponEntry(CouponEntry, IsHandled, ErrorMsg, BarcodeNo, CouponHeader, ReturnValue);
        if IsHandled then
            exit(ReturnValue);

        if CouponEntry.Status = CouponEntry.Status::Cancelled then begin
            ErrorMsg := StrSubstNo(Text034, BarcodeNo, CouponHeader.Description);
            exit(false);
        end;

        if (CouponEntry."First Valid Date" > 0D) and (CouponEntry."First Valid Date" > WorkDate()) then begin
            ErrorMsg := StrSubstNo(Text032, BarcodeNo, CouponHeader.Description, CouponEntry."First Valid Date");
            exit(false);
        end;

        if (CouponEntry."Last Valid Date" > 0D) and (CouponEntry."Last Valid Date" < WorkDate()) then begin
            ErrorMsg := StrSubstNo(Text033, BarcodeNo, CouponHeader.Description, CouponEntry."Last Valid Date");
            exit(false);
        end;

        exit(true);
    end;

    internal procedure LinkFBPToDefaultCoupon(var FBPHeader_p: Record "LSC FBP Header")
    var
        MemberManagementSetup: Record "LSC Member Management Setup";
        CouponHeader: Record "LSC Coupon Header";
        DefaultCouponCode: Code[10];
        Text050: Label 'Only %1 with %2 = %3 can be linked to default coupon';
    begin
        //This function creates default store coupon for the FBP or links the FBP to an existing storeif exist
        if FBPHeader_p."Coupon Creation Type" <> FBPHeader_p."Coupon Creation Type"::Automatic then
            Error(Text050, FBPHeader_p.TableCaption, FBPHeader_p.FieldCaption("Coupon Creation Type"), FBPHeader_p."Coupon Creation Type"::Automatic);

        //Read defaults from Mamber Management Setup
        MemberManagementSetup.Get();
        MemberManagementSetup.TestField("Extra Print Setup");
        MemberManagementSetup.TestField("Barcode Mask");

        DefaultCouponCode := DefaultCouponForFBP(FBPHeader_p);

        if DefaultCouponCode = '' then begin
            CouponHeader.Code := '';
            CouponHeader.Insert(true);
            DefaultCouponCode := CouponHeader.Code;
            CouponHeader."Coupon Reference No." := CopyStr(FBPHeader_p."No.", 1, MaxStrLen(CouponHeader."Coupon Reference No."));
        end else
            CouponHeader.Get(DefaultCouponCode);

        //Info from FBP Header
        CouponHeader."Coupon Issuer" := FBPHeader_p."Coupon Issuer";
        CouponHeader.Description := FBPHeader_p.Description;
        CouponHeader."Price Group" := FBPHeader_p."Price Group";
        CouponHeader."Validation Period ID" := FBPHeader_p."Validation Period ID";
        CouponHeader."Member Type" := FBPHeader_p."Member Type";
        CouponHeader."Member Value" := FBPHeader_p."Member Value";
        CouponHeader."Buyer ID" := FBPHeader_p."Buyer ID";
        CouponHeader."Buyer Group Code" := FBPHeader_p."Buyer Group Code";

        //Defaults
        CouponHeader.Type := CouponHeader.Type::"Store Coupon";
        CouponHeader."Discount Type" := CouponHeader."Discount Type"::"Discount %";
        CouponHeader.Value := 100;
        CouponHeader.Handling := CouponHeader.Handling::Discount;
        CouponHeader."No. of Items to Trigger" := 1;
        CouponHeader."Apply to No. of Items" := 1;
        CouponHeader."Calculation Type" := CouponHeader."Calculation Type"::Discount;
        CouponHeader."Coupon ID Method" := CouponHeader."Coupon ID Method"::"Serial No.";

        //Defaults from Member Management Setup
        CouponHeader."Extra Print Setup" := MemberManagementSetup."Extra Print Setup";
        CouponHeader."Barcode Mask" := MemberManagementSetup."Barcode Mask";
        CouponHeader."Barcode Element 1" := MemberManagementSetup."Barcode Element 1";
        CouponHeader."Barcode Element 2" := MemberManagementSetup."Barcode Element 2";
        CouponHeader."Barcode Element 3" := MemberManagementSetup."Barcode Element 3";
        CouponHeader."Barcode Element 4" := MemberManagementSetup."Barcode Element 4";
        CouponHeader."Barcode Element 5" := MemberManagementSetup."Barcode Element 5";
        CouponHeader."Barcode Element 6" := MemberManagementSetup."Barcode Element 6";
        CouponHeader."Barcode Element 7" := MemberManagementSetup."Barcode Element 7";
        CouponHeader."Barcode Element 8" := MemberManagementSetup."Barcode Element 8";

        //Validate the coupon
        CouponHeader.Validate(Status, "LSC Toggle Status"::Enabled);
        CouponHeader.Modify(true);

        //Update info in FBP Header
        FBPHeader_p."Store Coupon" := CouponHeader.Code;
        FBPHeader_p."Coupon Reference No." := CouponHeader."Coupon Reference No.";

        CreateCouponLinesFromFBP(FBPHeader_p, CouponHeader);
    end;

    internal procedure FindCouponPosTransLineForDiscount(PosDiscLine: Record "LSC POS Trans. Per. Disc. Type"; var CouponPosTransLine: Record "LSC POS Trans. Line"): Boolean
    var
        CouponCode: Code[10];
    begin
        Clear(CouponPosTransLine);

        if PosDiscLine."Coupon POS Trans. Line No." <> 0 then begin
            CouponPosTransLine.SetLoadFields("Coupon Code", "Coupon Barcode No.");
            if CouponPosTransLine.Get(PosDiscLine."Receipt No.", PosDiscLine."Coupon POS Trans. Line No.") then
                exit(true);
        end;

        CouponCode := GetTriggerCouponCode(PosDiscLine);
        if CouponCode = '' then
            exit(false);

        exit(FindUsedCouponPosTransLine(PosDiscLine."Receipt No.", CouponCode, CouponPosTransLine));
    end;

    internal procedure GetCouponUnitQty(POSTransLine: Record "LSC POS Trans. Line"): Decimal
    begin
        if not POSTransLine."Price in Barcode" then
            exit(POSTransLine.Quantity);

        if POSTransLine.Quantity > 0 then
            exit(1);
        if POSTransLine.Quantity < 0 then
            exit(-1);
        exit(0);
    end;

    #endregion

    #region Local procedures
    local procedure GetCouponHeader(var CouponHeader: Record "LSC Coupon Header"; CouponCode: Code[10]): Boolean
    begin
        if CouponHeader.Code = CouponCode then
            exit(true);
        exit(CouponHeader.Get(CouponCode));
    end;

    local procedure CalcMask(Mask: Code[22])
    var
        BarcodeMaskSegment: Record "LSC Barcode Mask Segment";
        BarcodeMaskRec: Record "LSC Barcode Mask";
        SegmentNo: Integer;
    begin
        SegmentBufferTEMP.Reset();
        SegmentBufferTEMP.DeleteAll();
        BarcodeMaskRec.Reset();
        BarcodeMaskRec.SetRange(Type, BarcodeMaskRec.Type::Coupon);
        BarcodeMaskRec.SetRange(Mask, Mask);
        if not BarcodeMaskRec.FindFirst() then
            exit;

        BarcodeMaskSegment.Reset();
        BarcodeMaskSegment.SetRange("Mask Entry No.", BarcodeMaskRec."Entry No.");
        BarcodeMaskSegment.SetFilter(Char, '<>%1', '');

        SegmentNo := 0;
        if BarcodeMaskRec.Prefix <> '' then begin
            SegmentNo := SegmentNo + 1;
            UpdateSegmentinfo('PREFIX', StrLen(BarcodeMaskRec.Prefix), SegmentNo);
        end;

        if BarcodeMaskSegment.FindSet() then
            repeat
                SegmentNo := SegmentNo + 1;
                UpdateSegmentinfo(BarcodeMaskSegment.Char, BarcodeMaskSegment.Length, SegmentNo);
            until BarcodeMaskSegment.Next() = 0;
    end;

    local procedure UpdateSegmentinfo(SegmentChar: Text[30]; SegmentLength: Integer; var SegmentNo: Integer)
    begin
        SegmentBufferTEMP.Reset();
        SegmentBufferTEMP.SetRange(Character, SegmentChar);
        SegmentBufferTEMP.SetRange(Decimals, SegmentNo);
        if SegmentBufferTEMP.FindFirst() then begin
            SegmentBufferTEMP.Length := SegmentLength;
            SegmentBufferTEMP.Modify();
        end
        else begin
            Clear(SegmentBufferTEMP);
            SegmentNo := SegmentNo + 1;
            SegmentBufferTEMP.No := SegmentNo;
            SegmentBufferTEMP.Character := SegmentChar;
            SegmentBufferTEMP.Length := SegmentLength;
            SegmentBufferTEMP.Decimals := SegmentNo;
            SegmentBufferTEMP.Insert();
        end;
    end;

    local procedure ReturnDiscount(DiscountValue: Decimal; NoOfDecimals: Integer; BarcodeMaskSegment: Record "LSC Barcode Mask Segment") Disc: Text[30]
    var
        FractionValue: Decimal;
        RoundingPrec: Decimal;
        IntegerValue: Integer;
        SegmentTooLongErr: Label 'According to the Barcode Mask, the length of the element no. %1 is %2, but currently it is %3 characters long.';
    begin
        if NoOfDecimals = 0 then
            Disc := Format(Round(DiscountValue, 1), 0, '<Integer>')
        else begin
            IntegerValue := Round(DiscountValue, 1, '<');
            FractionValue := DiscountValue - IntegerValue;
            RoundingPrec := 1 / Power(10, NoOfDecimals);
            Disc := Format(Round(FractionValue, RoundingPrec) + 0.0000000001, 0, '<Decimals>');
            if StrLen(Disc) < NoOfDecimals then
                Disc := Disc + CopyStr('000000000000000000000', 1, NoOfDecimals - StrLen(Disc));
            Disc := Format(IntegerValue, 0, '<Integer>') + CopyStr(Disc, 2, NoOfDecimals);
        end;
        if StrLen(Disc) < BarcodeMaskSegment.Length then
            Disc := CopyStr('0000000000000000000000', 1, BarcodeMaskSegment.Length - StrLen(Disc)) + Disc
        else
            if StrLen(Disc) > BarcodeMaskSegment.Length then
                Error(Text007, BarcodeMaskSegment."Segment No", BarcodeMaskSegment.Length, StrLen(Disc));
        exit(Disc);
    end;

    local procedure MarkUsedCoupons(POSTransaction: Record "LSC POS Transaction"; var CouponHeader2TEMP: Record "LSC Coupon Header")
    var
        POSTransLine: Record "LSC POS Trans. Line";
        POSTransLine2: Record "LSC POS Trans. Line";
        POSTransLineItem: Record "LSC POS Trans. Line";
        POSTransPeriodicDisc_local: Record "LSC POS Trans. Per. Disc. Type";
        PeriodicDiscount: Record "LSC Periodic Discount";
        Offer: Record "LSC Offer";
        CouponHeader: Record "LSC Coupon Header";
        PerDisc: Record "LSC Periodic Discount";
        DiscValPer: Record "LSC Validation Period";
        CouponHeaderTEMP: Record "LSC Coupon Header" temporary;
        SelectedItemsTEMP: Record "LSC Toplist Work Table" temporary;
        NoOfItemsForTenderCpn: Decimal;
        RemainingTenderDiscountForCpn: Decimal;
        UnitPriceForLine: Decimal;
        LineUnitQty: Decimal;
        TransactionTotalAmount: Decimal;
        NoOfCouponBeforeRounding, AppliedTenderCouponAmt : Decimal;
        RemainingEligibleAmtForCpn: Decimal;
        ResolvedCouponValue: Decimal;
        NoOfCpnsThatCanBeUsed: Integer;
        RemainingNoOfCpnsScanned: Integer;
        // No minimum clamp - RequiredCapacity may legitimately be 0 for a degenerate config (e.g. "No. of Items to Trigger" = 0); leave it at 0 rather than forcing at least 1.
        RequiredCapacity: Integer;
        CouponQtyMarkedValid: Dictionary of [Code[20], Integer];
        CurrentQtyMarked: Integer;
        TriggerCouponOfferFound: Boolean;
        NeedToRecalcDiscounts: Boolean;
        AboveOrBelowMinimum: Boolean;
        NoTimeLimit: Boolean;
        IsHandled: Boolean;
    begin
        POSTransLine.Reset();
        POSTransLine.SetRange("Receipt No.", POSTransaction."Receipt No.");
        POSTransLine.SetFilter("Entry Type", '%1|%2', POSTransLine."Entry Type"::Coupon, POSTransLine."Entry Type"::Payment);
        POSTransLine.SetRange("Coupon Function", POSTransLine."Coupon Function"::Use);
        POSTransLine.SetFilter("Coupon Code", '<>%1', '');
        if POSTransLine.IsEmpty then // No Coupons were scanned in this POS Transaction
            exit;

        IsHandled := false;
        OnBeforeModifyPOSTransLineOnMarkUsedCoupons(POSTransaction, POSTransLine, CouponHeader2TEMP, IsHandled);
        if IsHandled then
            exit;

        POSTransLine.ModifyAll("Valid in Transaction", false);
        POSTransLine.ModifyAll(Amount, 0);

        CouponHeaderTEMP.Reset();
        CouponHeaderTEMP.DeleteAll();

        POSTransPeriodicDisc_local.Reset();
        POSTransPeriodicDisc_local.SetRange("Receipt No.", POSTransaction."Receipt No.");
        POSTransPeriodicDisc_local.SetRange(DiscType, POSTransPeriodicDisc_local.DiscType::Coupon);
        if POSTransLine.FindSet() then
            repeat
                POSTransPeriodicDisc_local.SetRange("Coupon POS Trans. Line No.", POSTransLine."Line No.");
                PosFunc.PosTransDiscSetTableFilter(1, POSTransPeriodicDisc_local);
                if PosFunc.PosTransDiscFindSetRec(1, POSTransPeriodicDisc_local) then
                    repeat
                        if POSTransPeriodicDisc_local."Coupon Quantity" > 0 then
                            if not CouponHeaderTEMP.Get(POSTransPeriodicDisc_local."Coupon Code") then begin
                                CouponHeaderTEMP.Code := POSTransPeriodicDisc_local."Coupon Code";
                                CouponHeaderTEMP."Apply to No. of Items" := Round(POSTransPeriodicDisc_local."Coupon Quantity", 1, '>');
                                CouponHeaderTEMP.Insert();
                            end else begin
                                CouponHeaderTEMP."Apply to No. of Items" := CouponHeaderTEMP."Apply to No. of Items" +
                                  Round(POSTransPeriodicDisc_local."Coupon Quantity", 1, '>');
                                CouponHeaderTEMP.Modify();
                            end
                        else
                            PosFunc.PosTransDiscDeleteRec(POSTransPeriodicDisc_local);
                    until PosFunc.PosTransDiscNextRec(1, 1, POSTransPeriodicDisc_local) = 0;
            until POSTransLine.Next() = 0;

        CouponHeaderTEMP.Reset();
        CouponHeaderTEMP.SetRange("Calculation Type", CouponHeaderTEMP."Calculation Type"::Discount);

        POSTransLine.Reset();
        POSTransLine.SetRange("Receipt No.", POSTransaction."Receipt No.");
        POSTransLine.SetRange("Entry Type", POSTransLine."Entry Type"::Coupon);
        POSTransLine.SetRange("Coupon Function", POSTransLine."Coupon Function"::Use);
        POSTransLine.SetRange("Entry Status", POSTransLine."Entry Status"::" ");
        if CouponHeaderTEMP.FindSet() then
            repeat
                POSTransLine.SetRange("Coupon Code", CouponHeaderTEMP.Code);
                if POSTransLine.FindSet() then
                    repeat
                        POSTransLine."Valid in Transaction" := true;
                        POSTransLine.Modify();
                        CouponHeaderTEMP."Apply to No. of Items" := CouponHeaderTEMP."Apply to No. of Items" - 1;
                    until (CouponHeaderTEMP."Apply to No. of Items" <= 0) or (POSTransLine.Next() = 0);
            until CouponHeaderTEMP.Next() = 0;

        POSTransLine.Reset();
        POSTransLine.SetRange("Receipt No.", POSTransaction."Receipt No.");
        POSTransLine.SetRange("Entry Type", POSTransLine."Entry Type"::Coupon);
        POSTransLine.SetRange("Coupon Function", POSTransLine."Coupon Function"::Use);
        POSTransLine.SetRange("Entry Status", POSTransLine."Entry Status"::" ");
        POSTransLine.SetRange("Valid in Transaction", false);  //Are the un-unsed coupons trigger coupons for offers?
        POSTransPeriodicDisc_local.Reset();
        POSTransPeriodicDisc_local.SetRange("Receipt No.", POSTransaction."Receipt No.");
        POSTransPeriodicDisc_local.SetFilter("Offer No.", '<>%1', '');
        PosFunc.PosTransDiscSetTableFilter(1, POSTransPeriodicDisc_local);
        NeedToRecalcDiscounts := true;
        if POSTransLine.FindSet() then
            repeat
                if CouponHeader.Get(POSTransLine."Coupon Code") then begin
                    TriggerCouponOfferFound := false;
                    if CouponHeader."Calculation Type" = CouponHeader."Calculation Type"::"Triggers Offer" then begin
                        if NeedToRecalcDiscounts then
                            NeedToRecalcDiscounts := false;
                        if PosFunc.PosTransDiscFindSetRec(1, POSTransPeriodicDisc_local) then
                            repeat
                                case POSTransPeriodicDisc_local.DiscType of
                                    POSTransPeriodicDisc_local.DiscType::Deal,
                                  POSTransPeriodicDisc_local.DiscType::Promotion:
                                        if Offer.Get(POSTransPeriodicDisc_local."Offer No.") then
                                            if Offer."Coupon Code" = CouponHeader.Code then begin
                                                if not CouponQtyMarkedValid.Get(POSTransPeriodicDisc_local."Offer No.", CurrentQtyMarked) then
                                                    CurrentQtyMarked := 0;
                                                if (Offer."Coupon Qty Needed" <= 0) or (CurrentQtyMarked < Offer."Coupon Qty Needed") then begin
                                                    TriggerCouponOfferFound := true;
                                                    CouponQtyMarkedValid.Set(POSTransPeriodicDisc_local."Offer No.", CurrentQtyMarked + 1);
                                                    POSTransLine2 := POSTransLine;
                                                    POSTransLine2."Valid in Transaction" := true;
                                                    POSTransLine2.Modify();
                                                end;
                                            end;
                                    POSTransPeriodicDisc_local.DiscType::"Periodic Disc.",
                                  POSTransPeriodicDisc_local.DiscType::"Line Discount",
                                  POSTransPeriodicDisc_local.DiscType::"Tender Type",
                                  POSTransPeriodicDisc_local.DiscType::"Total Discount":
                                        if PeriodicDiscount.Get(POSTransPeriodicDisc_local."Offer No.") then
                                            if PeriodicDiscount."Coupon Code" = CouponHeader.Code then begin
                                                if not CouponQtyMarkedValid.Get(POSTransPeriodicDisc_local."Offer No.", CurrentQtyMarked) then
                                                    CurrentQtyMarked := 0;
                                                if (PeriodicDiscount."Coupon Qty Needed" <= 0) or (CurrentQtyMarked < PeriodicDiscount."Coupon Qty Needed") then begin
                                                    TriggerCouponOfferFound := true;
                                                    CouponQtyMarkedValid.Set(POSTransPeriodicDisc_local."Offer No.", CurrentQtyMarked + 1);
                                                    POSTransLine2 := POSTransLine;
                                                    POSTransLine2."Valid in Transaction" := true;
                                                    POSTransLine2.Modify();
                                                end;
                                            end;
                                end;
                            until (PosFunc.PosTransDiscNextRec(1, 1, POSTransPeriodicDisc_local) = 0) or TriggerCouponOfferFound
                        else begin
                            PerDisc.SetRange("Coupon Code", CouponHeader.Code);
                            PerDisc.SetRange(Type, PerDisc.Type::"Tender Type");
                            PerDisc.SetRange(Status, PerDisc.Status::Enabled);
                            if PerDisc.FindFirst then
                                if DiscValPer.Get(PerDisc."Validation Period ID") then
                                    NoTimeLimit := (DiscValPer."Starting Date" = 0D) and (DiscValPer."Ending Date" = 0D);
                            if (DiscValPer."Starting Date" <> 0D) or (DiscValPer."Ending Date" <> 0D) or NoTimeLimit then
                                if (PosTransLine."Trans. Date" < DiscValPer."Starting Date") or ((DiscValPer."Ending Date" < PosTransLine."Trans. Date") and (DiscValPer."Ending Date" <> 0D)) or NoTimeLimit then begin
                                    TriggerCouponOfferFound := true;
                                    POSTransLine2 := POSTransLine;
                                    POSTransLine2."Valid in Transaction" := true;
                                    POSTransLine2.Modify();
                                end;
                        end;
                        OnAfterPOSTransDiscFindSetRec(POSTransaction, POSTransLine, POSTransLine2, CouponHeader);
                    end;
                end;
            until POSTransLine.Next() = 0;

        SelectedItemsTEMP.Reset();
        SelectedItemsTEMP.DeleteAll();

        OnAfterPOSTransDiscRecalc(POSTransaction, POSTransLine, POSTransLine2, CouponHeader, SelectedItemsTEMP);

        CouponHeader2TEMP.Reset();  //Payment Lines for Tender Coupons
        CouponHeader2TEMP.SetRange(Handling, CouponHeader2TEMP.Handling::Tender);
        if CouponHeader2TEMP.FindSet() then
            repeat
                CouponHeader.Get(CouponHeader2TEMP.Code);
                SelectedItemsTEMP.Reset();
                SelectedItemsTEMP.DeleteAll();
                IsHandled := false;
                OnBeforePaymentHandlingForTenderCoupon(POSTransaction, POSTransLine, CouponHeader2TEMP, CouponHeader, SelectedItemsTEMP, IsHandled);
                if IsHandled then
                    exit;
                NoOfItemsForTenderCpn := ReturnNoOfItemsForCoupon(CouponHeader2TEMP, POSTransaction, SelectedItemsTEMP);
                if (NoOfItemsForTenderCpn > 0) and ((CouponHeader2TEMP."Minimum Trans. Amount" > 0) or (CouponHeader2TEMP."Maximum Trans. Amount" > 0)) then begin
                    POSTransaction.CalcFields("Gross Amount", "Line Discount", "Total Discount");
                    TransactionTotalAmount := POSTransaction."Gross Amount" + POSTransaction."Line Discount" + POSTransaction."Total Discount";
                    if CouponHeader."Minimum Trans. Amount" > 0 then
                        if TransactionTotalAmount < CouponHeader."Minimum Trans. Amount" then
                            AboveOrBelowMinimum := true;
                    if CouponHeader."Maximum Trans. Amount" > 0 then
                        if TransactionTotalAmount > CouponHeader."Maximum Trans. Amount" then
                            AboveOrBelowMinimum := true;
                    if AboveOrBelowMinimum then
                        NoOfItemsForTenderCpn := 0;
                end;

                POSTransLine.Reset();
                POSTransLine.SetRange("Receipt No.", POSTransaction."Receipt No.");
                POSTransLine.SetRange("Entry Type", POSTransLine."Entry Type"::Payment);
                POSTransLine.SetRange("Coupon Function", POSTransLine."Coupon Function"::Use);
                POSTransLine.SetRange("Entry Status", POSTransLine."Entry Status"::" ");
                POSTransLine.SetRange("Coupon Code", CouponHeader2TEMP.Code);
                RequiredCapacity := POSTransLine.Count() * CouponHeader2TEMP."No. of Items to Trigger";

                ResolvedCouponValue := CouponHeader.Value;
                if POSTransLine.FindFirst() then
                    ResolvedCouponValue := POSTransLine."Coupon Amount";

                RemainingNoOfCpnsScanned := CouponHeader2TEMP."No. of Items to Trigger";
                RemainingTenderDiscountForCpn := RemainingNoOfCpnsScanned * ResolvedCouponValue;
                if NoOfItemsForTenderCpn >= 1 then begin  //CouponHeader."No. of Items to Trigger" THEN BEGIN
                    SelectedItemsTEMP.Reset();
                    SelectedItemsTEMP.SetCurrentKey(Amount);
                    POSTransLineItem.Reset();
                    POSTransLineItem.SetRange("Receipt No.", POSTransaction."Receipt No.");
                    POSTransLineItem.SetRange("Entry Type", POSTransLineItem."Entry Type"::Item);
                    POSTransLineItem.SetRange("Entry Status", POSTransLineItem."Entry Status"::" ");
                    NoOfCpnsThatCanBeUsed := 0;
                    AppliedTenderCouponAmt := 0;
                    if SelectedItemsTEMP.FindSet() then begin
                        NoOfCouponBeforeRounding := 0;
                        repeat
                            POSTransLineItem.SetRange(Number, SelectedItemsTEMP."No.");
                            if POSTransLineItem.FindSet() then
                                repeat
                                    LineUnitQty := GetCouponUnitQty(POSTransLineItem);
                                    if LineUnitQty > 0 then
                                        UnitPriceForLine := Round(POSTransLineItem.Amount / LineUnitQty, 0.01)
                                    else
                                        UnitPriceForLine := 0;
                                    if UnitPriceForLine >= ResolvedCouponValue then
                                        NoOfCpnsThatCanBeUsed := NoOfCpnsThatCanBeUsed + Round(LineUnitQty, 1, '<')
                                    else
                                        if ResolvedCouponValue > 0 then
                                            NoOfCouponBeforeRounding := NoOfCouponBeforeRounding + (POSTransLineItem.Amount / ResolvedCouponValue);
                                    RemainingTenderDiscountForCpn := RemainingTenderDiscountForCpn - POSTransLineItem.Amount;
                                    AppliedTenderCouponAmt += POSTransLineItem.Amount;
                                until (POSTransLineItem.Next() = 0) or (NoOfCpnsThatCanBeUsed + Round(NoOfCouponBeforeRounding, 1, '<') >= RequiredCapacity);
                        until (SelectedItemsTEMP.Next() = 0) or (NoOfCpnsThatCanBeUsed + Round(NoOfCouponBeforeRounding, 1, '<') >= RequiredCapacity);
                        if (NoOfCouponBeforeRounding > 0) and (NoOfCouponBeforeRounding <= 1) then
                            NoOfCouponBeforeRounding := 1;
                        NoOfCpnsThatCanBeUsed := NoOfCpnsThatCanBeUsed + Round(NoOfCouponBeforeRounding, 1, '<');
                    end;

                    OnBeforeApplyCpnsThatCanBeUsedToPOSLines(NoOfCpnsThatCanBeUsed, RemainingTenderDiscountForCpn, POSTransLineItem, SelectedItemsTEMP, CouponHeader);
                    POSTransLine.Reset();
                    POSTransLine.SetRange("Receipt No.", POSTransaction."Receipt No.");
                    POSTransLine.SetRange("Entry Type", POSTransLine."Entry Type"::Payment);
                    POSTransLine.SetRange("Coupon Function", POSTransLine."Coupon Function"::Use);
                    POSTransLine.SetRange("Entry Status", POSTransLine."Entry Status"::" ");
                    POSTransLine.SetRange("Coupon Code", CouponHeader2TEMP.Code);
                    RemainingEligibleAmtForCpn := AppliedTenderCouponAmt;
                    if POSTransLine.FindSet() then
                        repeat
                            if NoOfCpnsThatCanBeUsed >= CouponHeader."No. of Items to Trigger" then begin
                                POSTransLine."Valid in Transaction" := true;
                                IsHandled := false;
                                OnBeforeValidateCouponAmount(POSTransLine, IsHandled);
                                if not IsHandled then begin
                                    if RemainingEligibleAmtForCpn < POSTransLine."Coupon Amount" then
                                        POSTransLine.Validate(Amount, RemainingEligibleAmtForCpn)
                                    else
                                        POSTransLine.Validate(Amount, POSTransLine."Coupon Amount");
                                    RemainingEligibleAmtForCpn -= POSTransLine.Amount;
                                end;
                                POSTransLine.Modify();
                                NoOfCpnsThatCanBeUsed := NoOfCpnsThatCanBeUsed - CouponHeader."No. of Items to Trigger";
                            end;
                        until POSTransLine.Next() = 0;
                end;
            until CouponHeader2TEMP.Next() = 0;
    end;

    local procedure InsertPerDiscLineForCpn(var CouponUsePOSTransLine: Record "LSC POS Trans. Line"; CouponHeader: Record "LSC Coupon Header"; var SelectedItemLinesTEMP: Record "LSC Cash Declaration" temporary; POSTransaction: Record "LSC POS Transaction"): Boolean
    var
        ItemPOSTransLine: Record "LSC POS Trans. Line";
        CouponLine: Record "LSC Coupon Line";
        ItemVariantRegistration: Record "LSC Item Variant Registration";
        Item: Record Item;
        ItemSpecialGroupLink: Record "LSC Item/Special Group Link";
        CouponLineTypePerDisc: Interface "LSC ICouponLineTypePerDisc";
        CouponLineType: Enum "LSC Coupon Line Type";
        NoOfItemsSold: Decimal;
        CouponAmount, EmptyCouponAmount : Decimal;
        CalculateDiscountForLine: Boolean;
        IsHandled: Boolean;
    begin
        POSTransLineForCouponDiscTEMP.Reset();
        POSTransLineForCouponDiscTEMP.DeleteAll();

        CouponLine.Reset();
        CouponLine.SetCurrentKey("Coupon Code", "List Type", Type);
        CouponLine.SetRange("Coupon Code", CouponUsePOSTransLine."Coupon Code");
        CouponLine.SetRange("List Type", CouponLine."List Type"::Use);
        CouponLine.SetRange(Exclude, false);

        EmptyCouponAmount := 0;
        if (CouponHeader."Apply to No. of Items" > 0) and (CouponHeader."Calculation Type" = CouponHeader."Calculation Type"::Discount) and (CouponHeader.Value > 0)
            and (CouponHeader."Discount Type" = CouponHeader."Discount Type"::"Discount Amount") then
            CouponAmount := CouponUsePOSTransLine."Coupon Amount" * CouponHeader."Apply to No. of Items"
        else
            CouponAmount := CouponUsePOSTransLine."Coupon Amount";
        OnBeforeCouponUsePOSTransLine(CouponUsePOSTransLine, CouponAmount);
        CalculateDiscountForLine := false;
        foreach CouponLineType in Enum::"LSC Coupon Line Type".Ordinals() do begin //First pass - Select all where Exclude = False
            CouponLine.SetRange(Type, CouponLineType);
            if CouponLine.FindSet() then
                repeat
                    ItemPOSTransLine.Reset();
                    ItemPOSTransLine.SetRange("Receipt No.", CouponUsePOSTransLine."Receipt No.");
                    ItemPOSTransLine.SetRange("Entry Type", ItemPOSTransLine."Entry Type"::Item);
                    ItemPOSTransLine.SetFilter(Number, '<>%1', '');
                    ItemPOSTransLine.SetRange("Entry Status", ItemPOSTransLine."Entry Status"::" ");
                    ItemPOSTransLine.SetRange("Exchange Line", false);
                    OnAfterInsertPerDiscLineForCouponFilters(CouponHeader, ItemPOSTransLine, POSTransaction);

                    if CouponUsePOSTransLine."Coupon Linked to Line No." <> 0 then
                        ItemPOSTransLine.SetRange("Line No.", CouponUsePOSTransLine."Coupon Linked to Line No.");

                    IsHandled := false;
                    OnBeforeInsertPerDiscLineForCpnExcludeIsFalse(CouponLineType, ItemPOSTransLine, POSTransLineForCouponDiscTEMP, CouponHeader, CouponUsePOSTransLine, SelectedItemLinesTEMP, POSTransaction, CouponLine, CouponAmount, IsHandled);
                    if not IsHandled then begin
                        CouponLineTypePerDisc := CouponLineType;
                        CouponLineTypePerDisc.InsertPerDiscExcludedFalse(CouponUsePOSTransLine, ItemPOSTransLine, SelectedItemLinesTEMP,
                                    POSTransLineForCouponDiscTEMP, POSTransaction, CouponHeader, CouponLine, CouponAmount);
                    end;
                until CouponLine.Next() = 0;
        end;

        CouponAmount := 0;
        POSTransLineForCouponDiscTEMP.Reset();
        if not POSTransLineForCouponDiscTEMP.IsEmpty then begin
            CouponLine.SetRange(Exclude, true);
            foreach CouponLineType in enum::"LSC Coupon Line Type".Ordinals() do begin //Next pass - remove lines where Exclude = True
                CouponLine.SetRange(Type, CouponLineType);
                if CouponLine.FindSet() then
                    repeat
                        POSTransLineForCouponDiscTEMP.Reset();
                        POSTransLineForCouponDiscTEMP.SetRange("Unit of Measure", CouponLine."Unit of Measure");
                        IsHandled := false;
                        OnBeforeInsertPerDiscLineForCpnExcludeIsTrue(CouponLineType, POSTransLineForCouponDiscTEMP, CouponLine, SelectedItemLinesTEMP, POSTransaction, IsHandled);
                        if not IsHandled then begin
                            CouponLineTypePerDisc := CouponLineType;
                            CouponLineTypePerDisc.DeletePerDiscExcludedTrue(POSTransLineForCouponDiscTEMP, SelectedItemLinesTEMP, CouponLine);
                        end;
                    until CouponLine.Next() = 0;
            end;
        end;

        if CouponHeader."No. of Items to Trigger" > 1 then begin  //Next pass if more than one item is needed
            POSTransPeriodicDisc.Reset();
            POSTransPeriodicDisc.SetRange("Receipt No.", CouponUsePOSTransLine."Receipt No.");
            POSTransPeriodicDisc.SetRange("Coupon POS Trans. Line No.", CouponUsePOSTransLine."Line No.");
            POSTransPeriodicDisc.SetRange(DiscType, POSTransPeriodicDisc.DiscType::Coupon);
            NoOfItemsSold := 0;
            PosFunc.PosTransDiscSetTableFilter(1, POSTransPeriodicDisc);
            if PosFunc.PosTransDiscFindSetRec(1, POSTransPeriodicDisc) then
                repeat
                    if ItemPOSTransLine.Get(POSTransPeriodicDisc."Receipt No.", POSTransPeriodicDisc."Line No.") then begin
                        IF ItemPOSTransLine."Scale Item" or ItemPOSTransLine."Price in Barcode" or ItemPOSTransLine."Quantity in Barcode" then
                            IF ItemPOSTransLine.Quantity > 0 then
                                ItemPOSTransLine.Quantity := 1
                            else
                                ItemPOSTransLine.Quantity := -1;
                        NoOfItemsSold := NoOfItemsSold + ItemPOSTransLine.Quantity;
                    end;
                until PosFunc.PosTransDiscNextRec(1, 1, POSTransPeriodicDisc) = 0;
            if NoOfItemsSold < CouponHeader."No. of Items to Trigger" then
                if PosFunc.PosTransDiscFindSetRec(1, POSTransPeriodicDisc) then
                    repeat
                        if ItemPOSTransLine.Get(POSTransPeriodicDisc."Receipt No.", POSTransPeriodicDisc."Line No.") then
                            DeleteLinkedPOSTransDiscLines(ItemPOSTransLine, SelectedItemLinesTEMP);
                    until PosFunc.PosTransDiscNextRec(1, 1, POSTransPeriodicDisc) = 0;
        end;
    end;

    local procedure CheckForExcludeLines(ItemPOSTransLine: Record "LSC POS Trans. Line"; CouponCode: Code[10]): Boolean
    var
        CouponLine: Record "LSC Coupon Line";
        ItemVariantRegistration: Record "LSC Item Variant Registration";
        Item: Record Item;
        ItemSpecialGroupLink: Record "LSC Item/Special Group Link";
        CouponLineType: Enum "LSC Coupon Line Type";
        ReturnValue, IsHandled : Boolean;
    begin
        CouponLine.Reset();
        CouponLine.SetCurrentKey("Coupon Code", "List Type", Type);
        CouponLine.SetRange("Coupon Code", CouponCode);
        CouponLine.SetRange("List Type", CouponLine."List Type"::Use);
        CouponLine.SetRange(Exclude, true);
        foreach CouponLineType in Enum::"LSC Coupon Line Type".Ordinals() do begin
            CouponLine.SetRange(Type, CouponLineType);
            if CouponLine.FindSet() then
                repeat
                    IsHandled := false;
                    OnCheckForExcludeLines(CouponLine, ItemPOSTransLine, ReturnValue, IsHandled);
                    if IsHandled then
                        exit(ReturnValue);

                    case CouponLineType of
                        CouponLineType::Item:
                            begin
                                if CouponLine."Variant Type" = CouponLine."Variant Type"::"Dimension 1" then begin
                                    ItemVariantRegistration.Reset();
                                    ItemVariantRegistration.SetCurrentKey("Item No.", "Variant Dimension 1");
                                    ItemVariantRegistration.SetRange("Item No.", CouponLine."No.");
                                    ItemVariantRegistration.SetRange("Variant Dimension 1", CouponLine."Variant or Dim 1 Code");
                                    ItemVariantRegistration.SetRange(Variant, ItemPOSTransLine."Variant Code");
                                    if ItemVariantRegistration.FindFirst() then
                                        exit(true);
                                end else
                                    if CouponLine."Variant Type" = CouponLine."Variant Type"::Variant then begin
                                        if (ItemPOSTransLine.Number = CouponLine."No.") and (ItemPOSTransLine."Variant Code" = CouponLine."Variant or Dim 1 Code") then
                                            exit(true);
                                    end else
                                        if (ItemPOSTransLine.Number = CouponLine."No.") then
                                            exit(true);
                            end;
                        CouponLineType::"Product Group":
                            if Item.Get(ItemPOSTransLine.Number) then
                                if Item."LSC Retail Product Code" = CouponLine."No." then
                                    exit(true);
                        CouponLineType::"Item Category":
                            if Item.Get(ItemPOSTransLine.Number) then
                                if Item."Item Category Code" = CouponLine."No." then
                                    exit(true);
                        CouponLineType::"Special Group":
                            begin
                                ItemSpecialGroupLink.Reset();
                                ItemSpecialGroupLink.SetCurrentKey("Special Group Code");
                                ItemSpecialGroupLink.SetRange("Special Group Code", CouponLine."No.");
                                ItemSpecialGroupLink.SetRange("Item No.", ItemPOSTransLine.Number);
                                if ItemSpecialGroupLink.FindFirst() then
                                    exit(true);
                            end;
                        CouponLineType::All:
                            exit(true);
                    end;
                until CouponLine.Next() = 0;
        end;
        exit(false);
    end;

    local procedure ReturnNoOfItemsForCoupon(CouponHeader: Record "LSC Coupon Header"; POSTransaction: Record "LSC POS Transaction"; var SelectedItemsTEMP: Record "LSC Toplist Work Table" temporary) NoOfItems: Decimal
    var
        CouponLine: Record "LSC Coupon Line";
        POSTransLine: Record "LSC POS Trans. Line";
        Item: Record Item;
        ItemSpecialGroupLink: Record "LSC Item/Special Group Link";
        LineFound, IsHandled : Boolean;
    begin
        NoOfItems := 0;
        POSTransLine.Reset();
        POSTransLine.SetRange("Receipt No.", POSTransaction."Receipt No.");
        POSTransLine.SetRange("Entry Type", POSTransLine."Entry Type"::Item);
        POSTransLine.SetFilter(Number, '<>%1', '');
        POSTransLine.SetRange("Entry Status", POSTransLine."Entry Status"::" ");
        POSTransLine.SetFilter(Quantity, '<>0');

        CouponLine.Reset();
        CouponLine.SetCurrentKey("Coupon Code", "List Type", Type);
        CouponLine.SetRange("Coupon Code", CouponHeader.Code);
        CouponLine.SetRange("List Type", CouponLine."List Type"::Use);
        LineFound := false;
        if POSTransLine.FindSet() then
            repeat
                CouponLine.SetRange(Type, CouponLine.Type::All);
                CouponLine.SetRange("No.");
                if CouponLine.FindLast() then begin
                    if not CouponLine.Exclude then
                        UpdateSelItemsForCpnLine(POSTransLine, SelectedItemsTEMP, LineFound, NoOfItems);
                end else
                    if Item.Get(POSTransLine.Number) then begin
                        CouponLine.SetRange(Type, CouponLine.Type::Item);
                        CouponLine.SetRange("No.", Item."No.");
                        if CouponLine.FindLast() then begin
                            if not CouponLine.Exclude then
                                UpdateSelItemsForCpnLine(POSTransLine, SelectedItemsTEMP, LineFound, NoOfItems);
                        end
                        else begin
                            CouponLine.SetRange(Type, CouponLine.Type::"Product Group");
                            CouponLine.SetRange("No.", Item."LSC Retail Product Code");
                            if CouponLine.FindLast() and (Item."LSC Retail Product Code" <> '') then begin
                                if not CouponLine.Exclude then
                                    UpdateSelItemsForCpnLine(POSTransLine, SelectedItemsTEMP, LineFound, NoOfItems);
                            end
                            else begin
                                CouponLine.SetRange(Type, CouponLine.Type::"Item Category");
                                CouponLine.SetRange("No.", Item."Item Category Code");
                                if CouponLine.FindLast() and (Item."Item Category Code" <> '') then begin
                                    if not CouponLine.Exclude then
                                        UpdateSelItemsForCpnLine(POSTransLine, SelectedItemsTEMP, LineFound, NoOfItems);
                                end
                                else begin
                                    IsHandled := false;
                                    OnAfterReturnNoOfItemsForCoupon(CouponLine, Item, POSTransLine, SelectedItemsTEMP, LineFound, NoOfItems, IsHandled);
                                    if not IsHandled then begin
                                        CouponLine.SetRange(Type, CouponLine.Type::"Special Group");
                                        CouponLine.SetRange("No.");
                                        if CouponLine.FindSet() then
                                            repeat
                                                ItemSpecialGroupLink.Reset();
                                                ItemSpecialGroupLink.SetCurrentKey("Special Group Code", "Item No.");
                                                ItemSpecialGroupLink.SetRange("Special Group Code", CouponLine."No.");
                                                ItemSpecialGroupLink.SetRange("Item No.", Item."No.");
                                                if ItemSpecialGroupLink.FindFirst() then
                                                    if not CouponLine.Exclude then
                                                        UpdateSelItemsForCpnLine(POSTransLine, SelectedItemsTEMP, LineFound, NoOfItems);
                                            until (CouponLine.Next() = 0) or LineFound;
                                    end;
                                end;
                            end;
                        end;
                    end;
            until POSTransLine.Next() = 0;
    end;

    local procedure LoadValidCouponsForItem(CouponCode: Code[10]; var ValidCouponsForItemTEMP: Record "LSC Coupon Header" temporary)
    begin
        if not ValidCouponsForItemTEMP.Get(CouponCode) then begin
            Clear(ValidCouponsForItemTEMP);
            ValidCouponsForItemTEMP.Code := CouponCode;
            ValidCouponsForItemTEMP.Insert();
        end;
    end;

    local procedure SortPOSTransPeriodicDiscLines(POSTransPeriodicDisc: Record "LSC POS Trans. Per. Disc. Type")
    var
        POSTransPeriodicDiscTEMP: Record "LSC POS Trans. Per. Disc. Type" temporary;
        LineNo: Integer;
    begin
        POSTransPeriodicDiscTEMP.Reset();
        POSTransPeriodicDiscTEMP.DeleteAll();

        POSTransPeriodicDisc.SetRange("Receipt No.", POSTransPeriodicDisc."Receipt No.");
        POSTransPeriodicDisc.SetRange("Line No.", POSTransPeriodicDisc."Line No.");
        POSTransPeriodicDisc.SetRange(DiscType, POSTransPeriodicDisc.DiscType);
        PosFunc.PosTransDiscSetTableFilter(3, POSTransPeriodicDisc);
        LineNo := 0;
        if PosFunc.PosTransDiscFindSetRec(3, POSTransPeriodicDisc) then
            repeat
                LineNo := LineNo + 1;
                POSTransPeriodicDiscTEMP := POSTransPeriodicDisc;
                if POSTransPeriodicDisc."Coupon Discount Amount" <> 0 then
                    POSTransPeriodicDiscTEMP."No." := LineNo + 1000000
                else
                    POSTransPeriodicDiscTEMP."No." := LineNo;
                POSTransPeriodicDiscTEMP.Insert();
                PosFunc.PosTransDiscDeleteRec(POSTransPeriodicDisc);
            until PosFunc.PosTransDiscNextRec(3, 1, POSTransPeriodicDisc) = 0;
        POSTransPeriodicDiscTEMP.Reset();
        if POSTransPeriodicDiscTEMP.FindSet() then
            repeat
                POSTransPeriodicDisc := POSTransPeriodicDiscTEMP;
                PosFunc.PosTransDiscUpdateRec(POSTransPeriodicDisc);
            until POSTransPeriodicDiscTEMP.Next() = 0;
    end;

    local procedure DefaultCouponForFBP(FBPHeader_p: Record "LSC FBP Header"): Code[10]
    var
        CouponHeader: Record "LSC Coupon Header";
    begin
        CouponHeader.Reset();
        CouponHeader.SetCurrentKey("Coupon Issuer", "Coupon Reference No.");
        CouponHeader.SetRange("Coupon Issuer", FBPHeader_p."Coupon Issuer");
        CouponHeader.SetRange("Coupon Reference No.", FBPHeader_p."No.");
        CouponHeader.SetRange(Type, CouponHeader.Type::"Store Coupon");
        if CouponHeader.FindFirst() then
            exit(CouponHeader.Code)
        else
            exit('');
    end;

    local procedure CreateCouponLinesFromFBP(FBPHeader_p: Record "LSC FBP Header"; CouponHeader_p: Record "LSC Coupon Header")
    var
        CouponLine: Record "LSC Coupon Line";
        FBPLine: Record "LSC FBP Line";
    begin
        //Copy FBP lines to Coupon lines

        //Delete existing coupon lines if they exist.
        CouponLine.Reset();
        CouponLine.SetRange("Coupon Code", FBPHeader_p."Store Coupon");
        CouponLine.DeleteAll(true);

        FBPLine.Reset();
        FBPLine.SetRange("FBP No.", FBPHeader_p."No.");
        if FBPLine.FindSet() then
            repeat
                CouponLine.Reset();
                CouponLine."Coupon Code" := FBPHeader_p."Store Coupon";
                CouponLine."List Type" := CouponLine."List Type"::Use;
                CouponLine."Line No." := FBPLine."Line No.";
                CouponLine.Type := "LSC Coupon Line Type".FromInteger(FBPLine.Type.AsInteger());
                CouponLine."No." := FBPLine."No.";
                CouponLine."Variant or Dim 1 Code" := FBPLine."Variant or Dim 1 Code";
                CouponLine.Description := FBPLine.Description;
                CouponLine."Unit of Measure" := FBPLine."Unit of Measure";
                CouponLine."Coupon Header Status" := CouponHeader_p.Status;
                CouponLine."Coupon Type" := CouponHeader_p.Type;
                CouponLine."Variant Type" := FBPLine."Variant Type";
                CouponLine.Exclude := FBPLine.Exclude;
                CouponLine.Insert(true);
            until FBPLine.Next() = 0;
    end;

    local procedure Expired(LastValidDate: Date): Boolean
    begin
        if (LastValidDate > 0D) and (LastValidDate < Today) then
            exit(true)
        else
            exit(false);
    end;

    internal procedure CouponIsValidForMember(BarcodeNo: Code[22]; var CouponHeader: Record "LSC Coupon Header"; MemberCardNo: Text[100]; var ErrorMsg: Text[250]): Boolean
    var
        CouponEntry: Record "LSC Coupon Entry";
        MembershipCardTemp: Record "LSC Membership Card" temporary;
        IsHandled, ReturnValue : Boolean;
        CouponMemberValueTxt: Label 'Coupon %1 %2 is only valid for members in %3 %4.';
        EmptyMemberCardTxt: Label 'Coupon %1 %2 is only valid for Members.';
        EmptyMemberAccountTxt: Label 'Membership Card %1 does not have a valid Membership Account No. Coupon %2 %3 is only valid for Members.';
        MaximumUsageReachedTxt: Label 'Coupon %1 %2 has already reached the maximum no. of usage. It can only be used %3 times pr. Membership Account.';
    begin
        OnBeforeCouponIsValidForMember(CouponEntry, BarcodeNo, CouponHeader, ErrorMsg, MemberCardNo, IsHandled, ReturnValue);
        if IsHandled then
            exit(ReturnValue);

        if (CouponHeader."Member Value" <> '') or (CouponHeader."Max per Member" > 0) then begin
            if MemberCardNo = '' then begin
                ErrorMsg := StrSubstNo(EmptyMemberCardTxt, BarcodeNo, CouponHeader.Description);
                exit(false);
            end;
            MembershipCardTemp."Card No." := MemberCardNo;
            PosFunc.GetMemberShipCardInfo(MembershipCardTemp);
            if MembershipCardTemp."Account No." = '' then begin
                ErrorMsg := StrSubstNo(EmptyMemberAccountTxt, MemberCardNo, BarcodeNo, CouponHeader.Description);
                exit(false);
            end;
        end;

        if CouponHeader."Member Value" <> '' then begin
            if ((CouponHeader."Member Type" = CouponHeader."Member Type"::Scheme) and
               (MembershipCardTemp."Scheme Code" <> CouponHeader."Member Value")) or
               ((CouponHeader."Member Type" = CouponHeader."Member Type"::Club) and
               (MembershipCardTemp."Club Code" <> CouponHeader."Member Value"))
            then begin
                ErrorMsg := StrSubstNo(CouponMemberValueTxt, BarcodeNo, CouponHeader.Description, CouponHeader."Member Type", CouponHeader."Member Value");
                exit(false);
            end;
        end;

        if CouponHeader."Max per Member" > 0 then begin
            CouponEntry.Reset();
            CouponEntry.SetRange("Coupon Code", CouponHeader.Code);
            CouponEntry.SetRange("Member Account No.", MembershipCardTemp."Account No.");
            CouponEntry.SetRange("Coupon Function", CouponEntry."Coupon Function"::Use);
            OnBeforeCheckMaxPerMemberReached(CouponEntry);
            if CouponEntry.Count >= CouponHeader."Max per Member" then begin
                ErrorMsg := StrSubstNo(MaximumUsageReachedTxt, BarcodeNo, CouponHeader.Description, CouponHeader."Max per Member");
                exit(false);
            end;
        end;
        exit(true);
    end;

    local procedure GetTriggerCouponCode(PosDiscLine: Record "LSC POS Trans. Per. Disc. Type"): Code[10]
    var
        PeriodicDiscount: Record "LSC Periodic Discount";
    begin
        if PosDiscLine."Coupon Code" <> '' then
            exit(PosDiscLine."Coupon Code");

        if PosDiscLine."Periodic Disc. Group" = '' then
            exit('');

        PeriodicDiscount.SetLoadFields("Coupon Code");
        if PeriodicDiscount.Get(PosDiscLine."Periodic Disc. Group") then
            exit(PeriodicDiscount."Coupon Code");

        exit('');
    end;

    local procedure FindUsedCouponPosTransLine(ReceiptNo: Code[20]; CouponCode: Code[10]; var CouponPosTransLine: Record "LSC POS Trans. Line"): Boolean
    begin
        CouponPosTransLine.Reset();
        CouponPosTransLine.SetRange("Receipt No.", ReceiptNo);
        CouponPosTransLine.SetRange("Entry Type", CouponPosTransLine."Entry Type"::Coupon);
        CouponPosTransLine.SetRange("Entry Status", CouponPosTransLine."Entry Status"::" ");
        CouponPosTransLine.SetRange("Coupon Function", CouponPosTransLine."Coupon Function"::Use);
        CouponPosTransLine.SetRange("Coupon Code", CouponCode);
        CouponPosTransLine.SetLoadFields("Coupon Code", "Coupon Barcode No.");
        exit(CouponPosTransLine.FindFirst());
    end;

    #endregion

    #region Integration Events

    [IntegrationEvent(false, false)]
    local procedure OnAfterPosTransDiscFindSetRec(POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var POSTransLine2: Record "LSC POS Trans. Line"; CouponHeader: Record "LSC Coupon Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateCouponHeader(var CouponHeader: Record "LSC Coupon Header"; CouponEntry: Record "LSC Coupon Entry"; var IsHandled: Boolean; var ReturnValue: Boolean; BarcodeNo: Code[22]; StoreNo: Code[10]; CheckPriceGroup: Boolean; var ErrorMsg: Text[250])
    begin
        // SetLoadFields being used for Coupon Entry record
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateCouponEntry(CouponEntry: Record "LSC Coupon Entry"; var IsHandled: Boolean; var ErrorMsg: Text[250]; BarcodeNo: Code[22]; CouponHeader: Record "LSC Coupon Header"; var ReturnValue: Boolean)
    begin
        // SetLoadFields being used for Coupon Entry record
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertItemsInTransaction(POSTransaction: Record "LSC POS Transaction"; var ItemsInTransactionTEMP: Record Item temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCouponsToIssueForPOSTrans(var POSTransaction: Record "LSC POS Transaction"; var CouponHeader: Record "LSC Coupon Header"; var CouponHeaderTEMP: Record "LSC Coupon Header" temporary; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckBarcodeMaskBeforeCheckBarcodeMaskCharacter(BarcodeMaskCharacter: Record "LSC Barcode Mask Character"; SegmentNo: integer; ElementType: Integer; CouponHeader: Record "LSC Coupon Header"; var ErrorMsg: Text[1000]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnReturnCouponHeaderBeforeCheckBarcodeMask(CouponBarcode: Code[22]; POSTerminalNo: Code[10]; var CouponHeader: Record "LSC Coupon Header"; var CouponEntry: Record "LSC Coupon Entry"; var ErrorMsg: Text[250]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnReturnValueFromBarcBeforeHandleRetValue(CouponHdr: Record "LSC Coupon Header"; CouponBarcode: Code[22]; BarcodeElementNo: Integer; BarcodeMask: Record "LSC Barcode Mask"; var RetValue: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeTransPeriodicDiscUpdate(var POSTransPeriodicDisc: Record "LSC POS Trans. Per. Disc. Type")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertCpnPOSTransPerDiscLine(var ItemPOSTransLine: Record "LSC POS Trans. Line"; CouponHeader: Record "LSC Coupon Header"; CouponUsePOSTransLine: Record "LSC POS Trans. Line"; var SelItemLineTEMP: Record "LSC Cash Declaration" temporary; POSTransaction: Record "LSC POS Transaction"; var CouponAmount: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCouponsToIssueForPOSTransStoreRestriction(var CouponIsValid: Boolean; var CouponHeader: Record "LSC Coupon Header"; POSTransaction: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnPeriodicDiscountFilterBeforeQtyAlreadyAppliedZero(var POSTransPeriodicDisc: Record "LSC POS Trans. Per. Disc. Type"; var SelectedItemLinesTEMP: Record "LSC Cash Declaration" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnPeriodicDiscountFilterAfterQtyAlreadyAppliedZero(var POSTransPeriodicDiscLocal: Record "LSC POS Trans. Per. Disc. Type"; var SelectedItemLinesTEMP: Record "LSC Cash Declaration" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnPOSTransLineFilterAfterQtyToUseNotZero(var CouponUsePOSTransLine: Record "LSC POS Trans. Line"; var SelectedItemLinesTEMP: Record "LSC Cash Declaration" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertPerDiscLineForCouponFilters(var CouponHeader: Record "LSC Coupon Header"; var ItemPOSTransLine: Record "LSC POS Trans. Line"; var POSTransaction: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertCashDeclaration(var SelItemLineTEMP: Record "LSC Cash Declaration" temporary; var CouponUsePOSTransLine: Record "LSC POS Trans. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnApplyCouponsToTransactionGetPOSSESSION(var POSSession: Codeunit "LSC POS Session")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnIsCouponValidOnBeforeValidateCouponHeader(var CouponHeader: Record "LSC Coupon Header"; var POSTransaction: Record "LSC POS Transaction"; var ErrorMsg: Text[250]; var Result: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertPerDiscLineForCouponInApplyCouponsToTransaction(POSTransaction: Record "LSC POS Transaction"; var SelectedItemLinesTEMP: Record "LSC Cash Declaration" temporary; var POSTransPeriodicDisc: Record "LSC POS Trans. Per. Disc. Type"; CalledFromTotalPressed: Boolean; CollectingOrder: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterIsCouponValidForItemLineExcludeIsTrue(var CouponLine: Record "LSC Coupon Line"; var ItemPOSTransLine: Record "LSC POS Trans. Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterNoLookupItemFilter(var CouponLine: Record "LSC Coupon Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeAssignQtyInTransactionInApplyCouponsToTransaction(POSTransaction: Record "LSC POS Transaction"; ItemPOSTransLine: Record "LSC POS Trans. Line"; var QtyInTransaction: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeAssigningQtyToUseInApplyCouponsToTransaction(POSTransaction: Record "LSC POS Transaction"; ItemPOSTransLine: Record "LSC POS Trans. Line"; var CouponHeaderTemp: Record "LSC Coupon Header" temporary; QtyAlreadyApplied: Decimal; AppliedToNoOfItems: Decimal; var TryToApplyToThisItemLine: Decimal; var QtyToUse: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeDistributingDiscountAmountOnAllItemLinesInApplyCouponsToTransaction(POSTransaction: Record "LSC POS Transaction"; var POSTransPeriodicDisc: record "LSC POS Trans. Per. Disc. Type"; var CouponHeaderTemp: Record "LSC Coupon Header" temporary; var SelectedItemLinesTemp: Record "LSC Cash Declaration" temporary; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeAssigningCouponDiscAmountInInsertCpnPOSTransPerDiscLine(POSTransaction: Record "LSC POS Transaction"; ItemPosTransLine: Record "LSC POS Trans. Line"; var POSTransPeriodicDisc: record "LSC POS Trans. Per. Disc. Type"; CouponHeader: Record "LSC Coupon Header"; var CouponAmount: Decimal; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('Implement interface "LSC ICouponLineTypePerDisc" and move your code there', '27.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnAfterInsertPerDiscLineForCpnExcludeIsTrue(var CouponLineType: Enum "LSC Coupon Line Type"; var POSTransactionForCouponDiscTemp: Record "LSC POS Trans. Line" temporary; var CouponLine: Record "LSC Coupon Line"; var SelectedItemLinesTemp: Record "LSC Cash Declaration" temporary)
    begin
    end;

    [Obsolete('Implement interface "LSC ICouponLineTypePerDisc" and move your code there', '27.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnAfterInsertPerDiscLineForCpnExcludeIsFalse(var CouponLineType: Enum "LSC Coupon Line Type"; var ItemPOSTransLine: Record "LSC POS Trans. Line"; var POSTransLineForCouponDiscTemp: Record "LSC POS Trans. Line" temporary; var CouponHeader: Record "LSC Coupon Header"; var CouponUsePOSTransLine: Record "LSC POS Trans. Line"; var SelectedItemLinesTemp: Record "LSC Cash Declaration" temporary; var POSTransaction: Record "LSC POS Transaction"; var CouponLine: Record "LSC Coupon Line"; var CouponAmount: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterReturnNoOfItemsForCoupon(var CouponLine: Record "LSC Coupon Line"; var Item: Record Item; var POSTransLine: Record "LSC POS Trans. Line"; var SelectedItemsTemp: Record "LSC Toplist Work Table" temporary; var LineFound: Boolean; var NoOfItems: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterIsCouponValidForItemLineExcludeIsFalse(var CouponLine: Record "LSC Coupon Line"; var POSTransLine: Record "LSC POS Trans. Line"; var SelectionCandidate: Boolean; var SelectionCandidateType: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdatePOSTransLineInApplyCouponsToTransaction(var POSTransaction: Record "LSC POS Transaction"; var POSTransPeriodicDisc: Record "LSC POS Trans. Per. Disc. Type"; var CollectingOrder: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertPOSTransLineForCouponFilters(var POSTransLine: Record "LSC POS Trans. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertCouponHeaderTEMPInApplyCouponsToTransaction(var CouponHeader: Record "LSC Coupon Header"; POSTransPeriodicDisc: record "LSC POS Trans. Per. Disc. Type"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterGetCouponHeader_ReturnCouponHeader(var CouponHeader: Record "LSC Coupon Header"; var CouponEntry: Record "LSC Coupon Entry"; var ErrorMsg: Text[250]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertPerDiscLineForCpnExcludeIsFalse(var CouponLineType: Enum "LSC Coupon Line Type"; var ItemPOSTransLine: Record "LSC POS Trans. Line"; var POSTransLineForCouponDiscTemp: Record "LSC POS Trans. Line" temporary; var CouponHeader: Record "LSC Coupon Header"; var CouponUsePOSTransLine: Record "LSC POS Trans. Line"; var SelectedItemLinesTemp: Record "LSC Cash Declaration" temporary; var POSTransaction: Record "LSC POS Transaction"; var CouponLine: Record "LSC Coupon Line"; var CouponAmount: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertPerDiscLineForCpnExcludeIsTrue(var CouponLineType: Enum "LSC Coupon Line Type"; var POSTransactionForCouponDiscTemp: Record "LSC POS Trans. Line" temporary; var CouponLine: Record "LSC Coupon Line"; var SelectedItemLinesTemp: Record "LSC Cash Declaration" temporary; POSTransaction: Record "LSC POS Transaction"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckForExcludeLines(CouponLine: Record "LSC Coupon Line"; ItemPOSTransLine: Record "LSC POS Trans. Line"; var ReturnValue: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeIsCouponValidForItemLineExcludeIsFalse(var CouponLine: Record "LSC Coupon Line"; var ItemPOSTransLine: Record "LSC POS Trans. Line"; var SelectionCandidate: Boolean; var SelectionCandidateType: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeIsCouponValidForItemLineExcludeIsTrue(var CouponLine: Record "LSC Coupon Line"; var ItemPOSTransLine: Record "LSC POS Trans. Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCouponsToIssueForPOSTrans(var POSTransaction: Record "LSC POS Transaction"; var CouponHeader: Record "LSC Coupon Header"; var CouponHeaderTEMP: Record "LSC Coupon Header" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCouponUsePOSTransLine(var CouponUsePOSTransLine: Record "LSC POS Trans. Line"; var CouponAmount: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCouponIsValidForMember(CouponEntry: Record "LSC Coupon Entry"; BarcodeNo: Code[22]; var CouponHeader: Record "LSC Coupon Header"; var ErrorMsg: Text[250]; var MemberCardNo: Text[100]; var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckMaxPerMemberReached(var CouponEntry: Record "LSC Coupon Entry")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeMemberCouponBufferInsert(var MemberCouponBuffer: Record "LSC Member Coupon Buffer"; CouponEntry: Record "LSC Coupon Entry")
    begin
        // SetLoadFields being used for Coupon Entry record
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterCouponUsePOSTransLine(var CouponUsePOSTransLine: Record "LSC POS Trans. Line"; var SelectedItemLinesTemp: Record "LSC Cash Declaration" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterPOSTransDiscRecalc(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var POSTransLine2: Record "LSC POS Trans. Line"; var CouponHeader: Record "LSC Coupon Header"; var SelectedItemsTEMP: Record "LSC Toplist Work Table" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePaymentHandlingForTenderCoupon(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CouponHeader2TEMP: Record "LSC Coupon Header" temporary; var CouponHeader: Record "LSC Coupon Header"; var SelectedItemsTEMP: Record "LSC Toplist Work Table" temporary; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckCouponErrorOnIsCouponValid(var CouponHeader: Record "LSC Coupon Header"; CouponEntry: Record "LSC Coupon Entry"; var POSTransaction: Record "LSC POS Transaction"; BarcodeNo: Code[22]; MemberCardNo: Text[100]; LastPOSTransLine: Record "LSC POS Trans. Line"; var ErrorMsg: Text[250]; var Result: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertPerDiscLineForCoupon(CouponUsePOSTransLine: Record "LSC POS Trans. Line"; CouponHeader: Record "LSC Coupon Header"; PosTransSourceType: Enum "LSC POS Trans. Source Type"; CalledFromTotalPressed: Boolean; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterGetNextNoSeriesCoupon(var WrkCode: Code[22]; BarcodeMask: Record "LSC Barcode Mask"; CouponHeader: Record "LSC Coupon Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeApplyCpnsThatCanBeUsedToPOSLines(var NoOfCpnsThatCanBeUsed: Integer; RemainingTenderDiscountForCpn: Decimal; var POSTransLineItem: Record "LSC POS Trans. Line"; var SelectedItemsTEMP: Record "LSC Toplist Work Table" temporary; CouponHeader: Record "LSC Coupon Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyPOSTransLineOnMarkUsedCoupons(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CouponHeader2TEMP: Record "LSC Coupon Header" temporary; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeApplyCouponsToTransaction(POSTransaction: Record "LSC POS Transaction"; CalledFromTotalPressed: Boolean; CollectingOrder: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateCouponBarcode(CouponHeader: Record "LSC Coupon Header"; SequenceNumber: Integer; var ErrorText: Text[250]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeIssueCoupon(CouponCode: Code[10]; SequenceNumber: Integer; var CouponEntry: Record "LSC Coupon Entry"; CpnAmt: Decimal; MemberAccountNo: Code[20]; FBPLedgerEntryNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeReturnCouponHeader(CouponBarcode: Code[22]; POSTerminalNo: Code[10]; var CouponHeader: Record "LSC Coupon Header"; var CouponEntry: Record "LSC Coupon Entry"; var ErrorMsg: Text[250]; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Event raised in GetMemberCouponList before finding coupon entries, allowing subscribers to modify filters on the CouponEntry record.
    /// </summary>
    /// <param name="CouponEntry">The coupon entry record with filters applied, before FindSet is called.</param>
    [IntegrationEvent(false, false)]
    local procedure OnGetMemberCouponListOnBeforeCouponEntryFindSet(var CouponEntry: Record "LSC Coupon Entry")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateCouponAmount(var POSTransLine: Record "LSC POS Trans. Line"; var IsHandled: Boolean)
    begin
    end;

    #endregion
}