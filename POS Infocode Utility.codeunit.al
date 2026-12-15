codeunit 99008905 "LSC POS Infocode Utility" implements "LSC IPOSInfocodeUtility"

{
    var
        ServiceLocator: Codeunit "LSC Service Locator";
        PosFuncProfile: Record "LSC POS Func. Profile";
        gInfoCode: Record "LSC Infocode";
        gTabSpecInfo: Record "LSC Table Specific Infocode";
        RefundInfoCodeBuffer: Record "LSC Refund Infocode Buffer" temporary;
        POSActions: Record "LSC POS Actions";
        POSActionInfocode: Code[20];
        ShiftLineOffset: Integer;
        Text020: Label 'Max. value for this infocode is %1';
        GTSReservered: Label 'Entry is already reserved by POS terminal %1.';

    procedure InfoCodeRequired(Module: Code[10]; "Code": Code[20]; Code2: Code[20]): Boolean
    var
        Item: Record Item;
        TenderType: Record "LSC Tender Type";
        TenderTypeCurrSetup: Record "LSC Tender Type Currency Setup";
        IncExpAccount: Record "LSC Income/Expense Account";
        Handled: Boolean;
        ReturnValue: Boolean;
        RetValue: Boolean;
    begin
        OnBeforeInfocodeRequired(Module, Code, Code2, Handled, ReturnValue, gTabSpecInfo);
        if Handled then
            exit(ReturnValue);
        Clear(gInfoCode);
        gTabSpecInfo.Reset;
        gTabSpecInfo.SetCurrentKey("Table ID", Value, Sequence);

        Clear(POSActions);

        if PosFuncProfile.Get(PosSession().FunctionalityProfileID) then;

        case Module of
            'ITEM':
                begin
                    gTabSpecInfo.SetRange("Table ID", Database::Item);
                    gTabSpecInfo.SetRange(Value, Code);
                    if gTabSpecInfo.FindFirst() then
                        exit(true)
                    else begin
                        if not Item.Get(Code) then
                            exit(false);
                        gTabSpecInfo.SetRange("Table ID", Database::"LSC Retail Product Group");
                        gTabSpecInfo.SetRange(Value, Item."LSC Retail Product Code");
                        if gTabSpecInfo.FindFirst() then
                            exit(true)
                        else begin
                            gTabSpecInfo.SetRange("Table ID", Database::"Item Category");
                            gTabSpecInfo.SetRange(Value, Item."Item Category Code");
                            if gTabSpecInfo.FindFirst() then
                                exit(true)
                        end;
                    end;
                    exit(false);
                end;
            'PAYMENT':
                begin
                    if not TenderType.Get(PosSession().StoreNo, Code) then
                        exit(false);
                    gTabSpecInfo.SetRange("Table ID", Database::"LSC Tender Type");
                    gTabSpecInfo.SetRange(Value, TenderType."Primary Key");
                    if gTabSpecInfo.FindFirst() then
                        exit(true)
                    else
                        exit(false);
                end;
            'CUSTOMER':
                begin
                    gTabSpecInfo.SetRange("Table ID", Database::Customer);
                    gTabSpecInfo.SetRange(Value, Code);
                    if gTabSpecInfo.FindFirst() then
                        exit(true)
                    else
                        exit(false);
                end;
            'VOID':
                if InfocodePOSActionExists("LSC Action Trigger"::"Void Transaction", POSActionInfocode) then begin
                    gInfoCode.Get(POSActionInfocode);
                    gTabSpecInfo."Table ID" := 0;
                    gTabSpecInfo.Value := '';
                    gTabSpecInfo."Infocode Code" := gInfoCode.Code;
                    exit(true);
                end else
                    exit(false);
            'END':
                if InfocodePOSActionExists("LSC Action Trigger"::"End of Transaction", POSActionInfocode) then begin
                    gInfoCode.Get(POSActionInfocode);
                    gTabSpecInfo."Table ID" := 0;
                    gTabSpecInfo.Value := '';
                    gTabSpecInfo."Infocode Code" := gInfoCode.Code;
                    exit(true);
                end else
                    exit(false);
            'START':
                if InfocodePOSActionExists("LSC Action Trigger"::"Start of Transaction", POSActionInfocode) then begin
                    gInfoCode.Get(POSActionInfocode);
                    gTabSpecInfo."Table ID" := 0;
                    gTabSpecInfo.Value := '';
                    gTabSpecInfo."Infocode Code" := gInfoCode.Code;
                    exit(true);
                end else
                    exit(false);
            'MARKUP':
                if InfocodePOSActionExists("LSC Action Trigger"::"Negative Discount Line", POSActionInfocode) then begin
                    gInfoCode.Get(POSActionInfocode);
                    gTabSpecInfo."Table ID" := 0;
                    gTabSpecInfo.Value := '';
                    gTabSpecInfo."Infocode Code" := gInfoCode.Code;
                    exit(true);
                end else
                    exit(false);
            'MARKDN':
                if InfocodePOSActionExists("LSC Action Trigger"::"Discount Line", POSActionInfocode) then begin
                    gInfoCode.Get(POSActionInfocode);
                    gTabSpecInfo."Table ID" := 0;
                    gTabSpecInfo.Value := '';
                    gTabSpecInfo."Infocode Code" := gInfoCode.Code;
                    exit(true);
                end else
                    exit(false);
            'REFUND':
                if InfocodePOSActionExists("LSC Action Trigger"::"Refund Sales", POSActionInfocode) then begin
                    gInfoCode.Get(POSActionInfocode);
                    gTabSpecInfo."Table ID" := 0;
                    gTabSpecInfo.Value := '';
                    gTabSpecInfo."Infocode Code" := gInfoCode.Code;
                    exit(true);
                end else
                    exit(false);
            'OVERRIDE':
                if InfocodePOSActionExists("LSC Action Trigger"::"Override Price in Line", POSActionInfocode) then begin
                    gInfoCode.Get(POSActionInfocode);
                    gTabSpecInfo."Table ID" := 0;
                    gTabSpecInfo.Value := '';
                    gTabSpecInfo."Infocode Code" := gInfoCode.Code;
                    exit(true);
                end else
                    exit(false);
            'VOID_L':
                if InfocodePOSActionExists("LSC Action Trigger"::"Void Line", POSActionInfocode) then begin
                    gInfoCode.Get(POSActionInfocode);
                    gTabSpecInfo."Table ID" := 0;
                    gTabSpecInfo.Value := '';
                    gTabSpecInfo."Infocode Code" := gInfoCode.Code;
                    exit(true);
                end else
                    exit(false);
            'TOTDISC':
                if InfocodePOSActionExists("LSC Action Trigger"::"Discount at Total", POSActionInfocode) then begin
                    gInfoCode.Get(POSActionInfocode);
                    gTabSpecInfo."Table ID" := 0;
                    gTabSpecInfo.Value := '';
                    gTabSpecInfo."Infocode Code" := gInfoCode.Code;
                    exit(true);
                end else
                    exit(false);
            'TENDER_D':
                if InfocodePOSActionExists("LSC Action Trigger"::"Tender Declaration", POSActionInfocode) then begin
                    gInfoCode.Get(POSActionInfocode);
                    gTabSpecInfo."Table ID" := 0;
                    gTabSpecInfo.Value := '';
                    gTabSpecInfo."Infocode Code" := gInfoCode.Code;
                    exit(true);
                end else
                    exit(false);
            'REM_TENDER':
                if InfocodePOSActionExists("LSC Action Trigger"::"Remove Tender", POSActionInfocode) then begin
                    gInfoCode.Get(POSActionInfocode);
                    gTabSpecInfo."Table ID" := 0;
                    gTabSpecInfo.Value := '';
                    gTabSpecInfo."Infocode Code" := gInfoCode.Code;
                    exit(true);
                end
                else
                    exit(false);
            'FLOAT_ENT':
                if InfocodePOSActionExists("LSC Action Trigger"::"Float Entry", POSActionInfocode) then begin
                    gInfoCode.Get(POSActionInfocode);
                    gTabSpecInfo."Table ID" := 0;
                    gTabSpecInfo.Value := '';
                    gTabSpecInfo."Infocode Code" := gInfoCode.Code;
                    exit(true);
                end
                else
                    exit(false);
            'INCEXP':
                begin
                    if not IncExpAccount.Get(PosSession().StoreNo, Code) then
                        exit(false);
                    gTabSpecInfo.SetRange("Table ID", Database::"LSC Income/Expense Account");
                    gTabSpecInfo.SetRange(Value, IncExpAccount."Primary Key");
                    exit(gTabSpecInfo.FindFirst());
                end;
            'NEGSALE':
                if InfocodePOSActionExists("LSC Action Trigger"::"Negative Quantity", POSActionInfocode) then begin
                    gInfoCode.Get(POSActionInfocode);
                    gTabSpecInfo."Table ID" := 0;
                    gTabSpecInfo.Value := '';
                    gTabSpecInfo."Infocode Code" := gInfoCode.Code;
                    exit(true);
                end else
                    exit(false);
            'NEG_ADJ':
                if InfocodePOSActionExists("LSC Action Trigger"::"Negative Adjustment", POSActionInfocode) then begin
                    gInfoCode.Get(POSActionInfocode);
                    gTabSpecInfo."Table ID" := 0;
                    gTabSpecInfo.Value := '';
                    gTabSpecInfo."Infocode Code" := gInfoCode.Code;
                    exit(true);
                end else
                    exit(false);
            'CURRENCY':
                if TenderTypeCurrSetup.Get(PosSession().StoreNo, Code2, Code) then begin
                    gTabSpecInfo.SetRange("Table ID", Database::"LSC Tender Type Currency Setup");
                    gTabSpecInfo.SetRange(Value, TenderTypeCurrSetup."Primary Key");
                    if gTabSpecInfo.FindFirst() then
                        exit(true)
                    else
                        exit(false);
                end;
            'OPENDRAWER':
                if InfocodePOSActionExists("LSC Action Trigger"::"Drawer Open", POSActionInfocode) then begin
                    gInfoCode.Get(POSActionInfocode);
                    gTabSpecInfo."Table ID" := 0;
                    gTabSpecInfo.Value := '';
                    gTabSpecInfo."Infocode Code" := gInfoCode.Code;
                    exit(true);
                end
                else
                    exit(false);
            'EXCHANGE':
                if InfocodePOSActionExists("LSC Action Trigger"::"Exchange Sales", POSActionInfocode) then begin
                    gInfoCode.Get(POSActionInfocode);
                    gTabSpecInfo."Table ID" := 0;
                    gTabSpecInfo.Value := '';
                    gTabSpecInfo."Infocode Code" := gInfoCode.Code;
                    exit(true);
                end else
                    exit(false);
            else begin
                OnFindModule(Module, gTabSpecInfo, PosFuncProfile, POSActions, POSActionInfocode, RetValue);
                exit(RetValue);
            end;
        end;
        exit(false);
    end;

    procedure SetInfoCode("Code": Code[20])
    begin
        gInfoCode.Get(Code);
        Clear(gTabSpecInfo);
        gTabSpecInfo."Table ID" := 0;
        gTabSpecInfo.Value := '';
        gTabSpecInfo."Infocode Code" := gInfoCode.Code;
    end;

    procedure NextInfoCode(var InfoCodeRec: Record "LSC Infocode"; LastCanceled: Boolean; SubCodeInput: Code[20]; CodeIsSet: Boolean; var LineRec: Record "LSC POS Trans. Line"; var InfocodeOnHeader: Boolean): Boolean
    begin
        if CodeIsSet then
            exit(true);
        if gInfoCode.Code <> '' then begin
            if InfoCodeRec.Code <> '' then begin
                if GetNextLinkedInfocode(InfoCodeRec, SubCodeInput, LastCanceled) then
                    exit(true);
                if GetNextFromRefundInfoCodeBuffer(InfoCodeRec, LineRec, InfocodeOnHeader) then begin
                    gInfoCode.Get(RefundInfoCodeBuffer."Infocode Code");
                    exit(true);
                end;
                exit(false);
            end else begin
                InfoCodeRec := gInfoCode;
                exit(true);
            end;
        end;

        if InfoCodeRec.Code <> '' then begin
            if GetNextLinkedInfocode(InfoCodeRec, SubCodeInput, LastCanceled) then
                exit(true);
            if gTabSpecInfo.HasFilter then
                if gTabSpecInfo.Next() <> 0 then begin
                    InfoCodeRec.Get(gTabSpecInfo."Infocode Code");
                    if gTabSpecInfo."Specific Parent Qty. Handling" then
                        InfoCodeRec."Parent Qty. Handling" := gTabSpecInfo."Parent Qty. Handling";
                    exit(true);
                end;
            if GetNextFromRefundInfoCodeBuffer(InfoCodeRec, LineRec, InfocodeOnHeader) then
                exit(true);
            exit(false);
        end else begin
            if InfoCodeRec.Get(gTabSpecInfo."Infocode Code") then begin
                if gTabSpecInfo."Specific Parent Qty. Handling" then
                    InfoCodeRec."Parent Qty. Handling" := gTabSpecInfo."Parent Qty. Handling";
                exit(true);
            end;
            if GetNextFromRefundInfoCodeBuffer(InfoCodeRec, LineRec, InfocodeOnHeader) then
                exit(true);
            exit(false);
        end;
    end;

    internal procedure GetNextLinkedInfocode(var InfocodeRec: Record "LSC Infocode"; SubCodeInput: Code[20]; CurrentInfocodeCanceled: Boolean): Boolean
    var
        InfoSubCode: Record "LSC Information Subcode";
    begin
        if CurrentInfocodeCanceled then
            exit(false);
        if InfoCodeRec."Linked Infocode" <> '' then begin
            if not InfoCodeRec.Get(InfoCodeRec."Linked Infocode") then
                exit(false);
            exit(true);
        end;
        if (SubCodeInput = '') then
            exit(false);
        if not InfoSubCode.Get(InfoCodeRec.Code, SubCodeInput) then
            exit(false);
        if InfoSubCode."Linked Infocode" = '' then
            exit(false);
        if not InfoCodeRec.Get(InfoSubCode."Linked Infocode") then
            exit(false);
        exit(true);
    end;

    #region Infocode Buffer - both for Refund and for modifier infocodes for deal items
    internal procedure GetNextFromRefundInfoCodeBuffer(var InfoCodeRec: Record "LSC Infocode"; var LineRec: Record "LSC POS Trans. Line"; var InfocodeOnHeader: Boolean): Boolean
    begin
        if RefundInfoCodeBuffer.Next() = 0 then
            exit(false);
        InfocodeOnHeader := false;
        InfoCodeRec.Get(RefundInfoCodeBuffer."Infocode Code");
        if gTabSpecInfo.Get(RefundInfoCodeBuffer."Table ID", RefundInfoCodeBuffer.Value, RefundInfoCodeBuffer."Infocode Code") then begin
            if LineRec."Line No." <> RefundInfoCodeBuffer."Line No." + ShiftLineOffset then //after the buffer has been populated, the line no. can have shifted when a previous modifier was inserted and the line numbers shifted
                LineRec.Get(LineRec."Receipt No.", RefundInfoCodeBuffer."Line No." + ShiftLineOffset);
            if gTabSpecInfo."Specific Parent Qty. Handling" then
                InfoCodeRec."Parent Qty. Handling" := gTabSpecInfo."Parent Qty. Handling";
        end;
        if RefundInfoCodeBuffer."On Inserting Linked Item" then
            InfoCodeRec."Parent Qty. Handling" := "LSC Infoc. Parent Qty. Handl."::MultiplyOptions;
        exit(true);
    end;

    internal procedure AddItemInfocodesToRefundBuffer(ReceiptNo: Code[20])
    var
        POSTransLine: Record "LSC POS Trans. Line";
    begin
        POSTransLine.SetRange("Receipt No.", ReceiptNo);
        POSTransLine.SetRange("Entry Type", "LSC POS Trans. Line Entry Type"::Item);
        if POSTransLine.FindSet() then
            repeat
                CheckInfoCodeForRefund(POSTransLine.Number, POSTransLine."Line No.");
            until POSTransLine.Next() = 0;
    end;

    internal procedure CheckInfoCodeForRefund(ItemNumber: Code[20]; POSTransLineNo: Integer): Boolean
    var
        TabSpecInfo: Record "LSC Table Specific Infocode";
        Item: Record "Item";
    begin
        exit(CheckInfoCodeForRefund(ItemNumber, POSTransLineNo, TabSpecInfo, Item));
    end;

    internal procedure CheckInfoCodeForRefund(ItemNumber: Code[20]; POSTransLineNo: Integer; var TabSpecInfo: Record "LSC Table Specific Infocode"; var Item: Record Item): Boolean
    begin
        TabSpecInfo.SetRange("Table ID", Database::Item);
        TabSpecInfo.SetRange(Value, ItemNumber);
        TabSpecInfo.SetFilter("When Required", '%1|%2', TabSpecInfo."When Required"::Always, TabSpecInfo."When Required"::Negative);
        TabSpecInfo.SetRange(Triggering, TabSpecInfo.Triggering::Automatic);
        exit(InsertItemInfocodesIntoBuffer(ItemNumber, POSTransLineNo, TabSpecInfo, Item, false));
    end;

    internal procedure CheckInfoCodesWhenInsertingLinkedItem(ItemNumber: Code[20]; POSTransLineNo: Integer): Boolean
    var
        TabSpecInfo: Record "LSC Table Specific Infocode";
        Item: Record "Item";
    begin
        exit(CheckInfoCodesWhenInsertingLinkedItem(ItemNumber, POSTransLineNo, TabSpecInfo, Item));
    end;

    internal procedure CheckInfoCodesWhenInsertingLinkedItem(ItemNumber: Code[20]; POSTransLineNo: Integer; var TabSpecInfo: Record "LSC Table Specific Infocode"; var Item: Record Item): Boolean
    begin
        TabSpecInfo.SetRange("Table ID", Database::Item);
        TabSpecInfo.SetRange(Value, ItemNumber);
        TabSpecInfo.SetFilter("When Required", '<>%1 & <>%2', TabSpecInfo."When Required"::Negative, TabSpecInfo."When Required"::"On Excluding Ingredient");
        TabSpecInfo.SetRange(Triggering, TabSpecInfo.Triggering::Automatic);
        exit(InsertItemInfocodesIntoBuffer(ItemNumber, POSTransLineNo, TabSpecInfo, Item, true));
    end;

    internal procedure CheckForInfocodesOnExcludingIngredient(ItemNumber: Code[20]; POSTransLineNo: Integer): Boolean
    var
        TabSpecInfo: Record "LSC Table Specific Infocode";
        Item: Record "Item";
    begin
        exit(CheckForInfocodesOnExcludingIngredient(ItemNumber, POSTransLineNo, TabSpecInfo, Item));
    end;

    internal procedure CheckForInfocodesOnExcludingIngredient(ItemNumber: Code[20]; POSTransLineNo: Integer; var TabSpecInfo: Record "LSC Table Specific Infocode"; var Item: Record Item): Boolean
    begin
        TabSpecInfo.SetRange("Table ID", Database::Item);
        TabSpecInfo.SetRange(Value, ItemNumber);
        TabSpecInfo.SetRange("When Required", TabSpecInfo."When Required"::"On Excluding Ingredient");
        TabSpecInfo.SetRange(Triggering, TabSpecInfo.Triggering::Automatic);
        exit(InsertItemInfocodesIntoBuffer(ItemNumber, POSTransLineNo, TabSpecInfo, Item, true));
    end;

    internal procedure InsertItemInfocodesIntoBuffer(ItemNumber: Code[20]; POSTransLineNo: Integer; var TabSpecInfo: Record "LSC Table Specific Infocode"; var Item: Record Item; OnInsertingDealItem: Boolean): Boolean
    begin
        if TabSpecInfo.FindSet() then begin
            repeat
                InsertIntoRefundInfoCodeBuffer(TabSpecInfo."Infocode Code", POSTransLineNo, TabSpecInfo."Table ID", TabSpecInfo.Value, OnInsertingDealItem);
            until TabSpecInfo.Next() = 0;
            exit(true);
        end;
        if not Item.Get(ItemNumber) then
            exit(false);
        TabSpecInfo.SetRange("Table ID", Database::"LSC Retail Product Group");
        TabSpecInfo.SetRange(Value, Item."LSC Retail Product Code");
        if TabSpecInfo.FindSet() then begin
            repeat
                InsertIntoRefundInfoCodeBuffer(TabSpecInfo."Infocode Code", POSTransLineNo, TabSpecInfo."Table ID", TabSpecInfo.Value, OnInsertingDealItem);
            until TabSpecInfo.Next() = 0;
            exit(true);
        end;
        TabSpecInfo.SetRange("Table ID", Database::"Item Category");
        TabSpecInfo.SetRange(Value, Item."Item Category Code");
        if TabSpecInfo.FindSet() then begin
            repeat
                InsertIntoRefundInfoCodeBuffer(TabSpecInfo."Infocode Code", POSTransLineNo, TabSpecInfo."Table ID", TabSpecInfo.Value, OnInsertingDealItem);
            until TabSpecInfo.Next() = 0;
            exit(true);
        end;
        exit(false);
    end;

    internal procedure InsertIntoRefundInfoCodeBuffer(InfocodeCode: Code[20]; LineNo: Integer; TableID: Integer; Value: Code[32]; ForLinkedItem: Boolean)
    begin
        RefundInfoCodeBuffer."Table ID" := TableID;
        RefundInfoCodeBuffer.Value := Value;
        RefundInfoCodeBuffer."Infocode Code" := InfocodeCode;
        RefundInfoCodeBuffer."Line No." := LineNo;
        RefundInfoCodeBuffer."On Inserting Linked Item" := ForLinkedItem;
        RefundInfoCodeBuffer.Insert();
        Clear(RefundInfoCodeBuffer);
    end;

    internal procedure InfocodeBuffer_UpdateShiftLineOffset(LineOffset: Integer)
    begin
        ShiftLineOffset += LineOffset;
    end;

    #endregion

    internal procedure IsInfoCodeValid(var InfoCodeRec: Record "LSC Infocode"; Line: Record "LSC POS Trans. Line"; Requested: Enum "LSC POS Trans. Request Infoc."): Boolean
    begin
        exit(IsInfoCodeValid(InfoCodeRec, Line, Requested, gTabSpecInfo));
    end;

    internal procedure IsInfoCodeValid(var InfoCodeRec: Record "LSC Infocode"; Line: Record "LSC POS Trans. Line"; Requested: Enum "LSC POS Trans. Request Infoc."; TableSpecificInfocode: Record "LSC Table Specific Infocode"): Boolean
    var
        RetailPriceUtils: Codeunit "LSC Retail Price Utils";
    begin
        if Requested = Requested::QtyHandlingSelectForOnly then
            exit((InfoCodeRec."Parent Qty. Handling" = InfoCodeRec."Parent Qty. Handling"::SelectOptionsFor));

        if not IsInfocodeTriggeringOK(TableSpecificInfocode, Requested) then
            exit(false);

        if not RetailPriceUtils.DiscValPerValid(InfoCodeRec."Infocode Validation Period ID", Today, Time) then
            exit(false);

        if not RetailPriceUtils.SalesTypeFilterPassed(TableSpecificInfocode."Sales Type Filter", Line."Sales Type") then
            exit(false);

        if not IsInfoCodeUOMValid(TableSpecificInfocode, Line) then
            exit(false);

        if not IsInfoCodeOncePerTransaction(InfoCodeRec, Line) then
            exit(false);

        if not InfocodePassesRandomRequirements(InfoCodeRec, Line) then
            exit(false);

        if not IsInfocodeRequired(InfoCodeRec, TableSpecificInfocode, Line) then
            exit(false);

        UpdateQuantityHandling(InfoCodeRec, TableSpecificInfocode);

        exit(true);
    end;

    internal procedure IsInputOk(InfoCodeRec: Record "LSC Infocode"; var TransactionContext: Record "LSC POS Transaction Context"; Line: Record "LSC POS Trans. Line"; MgrKeyActive: Boolean; Training: Boolean; var TSError: Boolean; Quantity: Decimal; SerialNo: Code[50]; EntryVariantCode: Code[10]; SetPrice: Boolean; NewPrice: Decimal; LinkedLineInserted: Boolean; var EntryLineNo: Integer): Boolean;
    begin
        exit(IsInputOk(InfoCodeRec, TransactionContext, Line, MgrKeyActive, Training, TSError, Quantity, SerialNo, EntryVariantCode, SetPrice, NewPrice, LinkedLineInserted, EntryLineNo, 0));
    end;

    internal procedure IsInputOk(InfoCodeRec: Record "LSC Infocode"; var TransactionContext: Record "LSC POS Transaction Context"; Line: Record "LSC POS Trans. Line"; MgrKeyActive: Boolean; Training: Boolean; var TSError: Boolean; Quantity: Decimal; SerialNo: Code[50]; EntryVariantCode: Code[10]; SetPrice: Boolean; NewPrice: Decimal; LinkedLineInserted: Boolean; var EntryLineNo: Integer; DataEntryPinNumber: Integer): Boolean;
    var
        Result, Canceled : Boolean;
        InfoTextDescription: Text;
    begin
        Canceled := TransactionContext.GetLastCanceled();
        InfoTextDescription := TransactionContext.GetInfoTextDescription();
        Result := IsInputOk(InfoCodeRec, TransactionContext.GetCurrInput(), InfoTextDescription, Line, Canceled, MgrKeyActive, Training, TSError, Quantity, SerialNo, EntryVariantCode, SetPrice, NewPrice, LinkedLineInserted, EntryLineNo, DataEntryPinNumber);
        TransactionContext.SetLastCanceled(Canceled);
        TransactionContext.SetInfoTextDescription(InfoTextDescription);
        exit(Result);
    end;

    procedure IsInputOk(InfoCodeRec: Record "LSC Infocode"; Input: Text; var ErrorTxt: Text; Line: Record "LSC POS Trans. Line"; var Canceled: Boolean; MgrKeyActive: Boolean; Training: Boolean; var TSError: Boolean; Quantity: Decimal; SerialNo: Code[50]; EntryVariantCode: Code[10]; SetPrice: Boolean; NewPrice: Decimal; LinkedLineInserted: Boolean; var EntryLineNo: Integer): Boolean
    begin
        exit(IsInputOk(InfoCodeRec, Input, ErrorTxt, Line, Canceled, MgrKeyActive, Training, TSError, Quantity, SerialNo, EntryVariantCode, SetPrice, NewPrice, LinkedLineInserted, EntryLineNo, 0));
    end;

    procedure IsInputOk(InfoCodeRec: Record "LSC Infocode"; Input: Text; var ErrorTxt: Text; Line: Record "LSC POS Trans. Line"; var Canceled: Boolean; MgrKeyActive: Boolean; Training: Boolean; var TSError: Boolean; Quantity: Decimal; SerialNo: Code[50]; EntryVariantCode: Code[10]; SetPrice: Boolean; NewPrice: Decimal; LinkedLineInserted: Boolean; var EntryLineNo: Integer; DataEntryPinNumber: Integer): Boolean
    var
        SubCodeRec: Record "LSC Information Subcode";
        InfoEntry: Record "LSC POS Trans. Infocode Entry";
        InfoEntry2: Record "LSC POS Trans. Infocode Entry";
        DataEntryType: Record "LSC POS Data Entry Type";
        Trans: Record "LSC POS Transaction";
        TmpDate: Date;
        IsHandled: Boolean;
        ReturnValue: Boolean;
        Text014: Label 'Input is required for this infocode';
        Text017: Label 'Invalid value in date';
        Text032: Label 'Min. length for this infocode is %1';
        Text033: Label 'Max. length for this infocode is %1';
    begin
        OnBeforeIsInputOkV3(InfoCodeRec, Input, ErrorTxt, Line, Canceled, MgrKeyActive, Training, TSError, Quantity, SerialNo, EntryVariantCode, SetPrice, NewPrice, LinkedLineInserted, EntryLineNo, IsHandled, ReturnValue);
        if IsHandled then
            exit(ReturnValue);

        if InfoCodeRec.Type = InfoCodeRec.Type::"Create Data Entry" then
            DataEntryType.Get(InfoCodeRec."Data Entry Type");
        Clear(SubCodeRec);
        if Input = '' then begin
            if InfoCodeRec.Type <> InfoCodeRec.Type::"Create Data Entry" then begin
                if InfoCodeRec."Input Required" then begin
                    ErrorTxt := Text014;
                    exit(false);
                end else begin
                    Canceled := true;
                    exit(true);
                end;
            end else begin
                if (InfoCodeRec."Allow MSR Cards") and (InfoCodeRec."Input Required") then begin
                    ErrorTxt := Text014;
                    exit(false);
                end;
            end;
        end;

        if not Trans.Get(Line."Receipt No.") then
            exit(false);

        case InfoCodeRec.Type of
            InfoCodeRec.Type::Selection:
                if not TypeSelection(Input, ErrorTxt, SubCodeRec, InfoCodeRec) then
                    exit(false);
            InfoCodeRec.Type::"Date Input":
                if Evaluate(TmpDate, Input) then
                    Input := Format(TmpDate, 0, 9)
                else begin
                    ErrorTxt := Text017;
                    exit(false)
                end;
            InfoCodeRec.Type::"Numeric Input":
                if not TypeNumericInput(Input, InfoCodeRec, ErrorTxt) then
                    exit(false);
            InfoCodeRec.Type::"Item Input":
                if not TypeItemInput(Input, ErrorTxt) then
                    exit(false);
            InfoCodeRec.Type::"Customer Input":
                if not TypeCustomerInput(Input, ErrorTxt) then
                    exit(false);
            InfoCodeRec.Type::"Staff Input":
                if not TypeStaffInput(Input, ErrorTxt) then
                    exit(false);
            InfoCodeRec.Type::"Create Data Entry":
                if not TypeCreateDataEntry(Input, MgrKeyActive, Training, TSError, Line, Trans, InfoCodeRec, ErrorTxt) then
                    exit(false);
            InfoCodeRec.Type::"Apply To Entry":
                if not TypeApplyToEntry(Input, MgrKeyActive, Training, TSError, Line, Trans, InfoCodeRec, ErrorTxt, DataEntryPinNumber) then
                    exit(false);
            else begin
                if InfoCodeRec.Type = InfoCodeRec.Type::"Text Input" then
                    if (InfoCodeRec."Max. Length" = 0) then
                        InfoCodeRec."Max. Length" := 100;
                if (InfoCodeRec."Min. Length" <> 0) and
                  (StrLen(Input) < InfoCodeRec."Min. Length")
                then begin
                    ErrorTxt := StrSubstNo(Text032, InfoCodeRec."Min. Length");
                    exit(false);
                end;
                if (InfoCodeRec."Max. Length" <> 0) and
                  (StrLen(Input) > InfoCodeRec."Max. Length")
                then begin
                    ErrorTxt := StrSubstNo(Text033, InfoCodeRec."Max. Length");
                    exit(false);
                end;
            end;
        end;

        if Quantity = 0 then
            Quantity := 1;

        if InfoCodeRec."Once per Transaction" then
            Line."Line No." := 0;

        POSTransInfoEntry_Initialize(Line, InfoEntry, InfoCodeRec, SubCodeRec, Input, Quantity, SerialNo, EntryVariantCode, SetPrice, NewPrice, LinkedLineInserted);

        Line.SetRecFilter;
        if (SubCodeRec."Trigger Function" = SubCodeRec."Trigger Function"::"Discount Gr.") and
           (InfoEntry."Transaction Type" = InfoEntry."Transaction Type"::"Sales Entry")
        then begin
            Line.SetRange("Line No.");
            Line.FindFirst;
            repeat
                if InfoEntry."Transaction Type" <> InfoEntry."Transaction Type"::Header then begin
                    InfoEntry."Line No." := Line."Line No.";
                    if (Line."Entry Type" = Line."Entry Type"::TotalDiscount) and (Line."Discount %" <> 0) then
                        InfoEntry.Amount := Line.Amount / Line."Discount %" * 100
                    else
                        InfoEntry.Amount := Line.Amount;
                    InfoEntry."Source Code" := Line.Number;
                    InfoEntry."Variant Code" := Line."Variant Code";
                end;
                OnBeforeInsertInfoEntry(InfoEntry, Line);
                if not InfoEntry.Insert then begin
                    if InfocodeWithMultipleSelection(InfoCodeRec) then begin
                        InfoEntry2.Reset;
                        InfoEntry2.SetRange("Receipt No.", InfoEntry."Receipt No.");
                        InfoEntry2.SetRange("Transaction Type", InfoEntry."Transaction Type");
                        InfoEntry2.SetRange("Line No.", InfoEntry."Line No.");
                        InfoEntry2.SetRange(Infocode, InfoEntry.Infocode);
                        if InfoEntry2.FindLast then begin
                            InfoEntry."Entry Line No." := InfoEntry2."Entry Line No." + 10000;
                            InfoEntry.Insert;
                        end;
                    end else begin
                        InfoEntry2.Get(
                          InfoEntry."Receipt No.", InfoEntry."Transaction Type", InfoEntry."Line No.",
                          InfoEntry.Infocode, InfoEntry."Entry Line No.");
                        InfoEntry2.TransferFields(InfoEntry, false);
                        InfoEntry2.Modify;
                    end;
                end;
            until Line.Next = 0;
        end
        else begin
            if (InfoEntry."Transaction Type" <> InfoEntry."Transaction Type"::Header) or (Line."Line No." <> 0) then begin
                InfoEntry."Line No." := Line."Line No.";
                if (Line."Entry Type" = Line."Entry Type"::TotalDiscount) and (Line."Discount %" <> 0) then
                    InfoEntry.Amount := Line.Amount / Line."Discount %" * 100
                else
                    InfoEntry.Amount := Line.Amount;
                InfoEntry."Source Code" := Line.Number;
                InfoEntry."Variant Code" := Line."Variant Code";
            end;
            OnBeforeInsertInfoEntry(InfoEntry, Line);
            if not InfoEntry.Insert then begin
                if InfocodeWithMultipleSelection(InfoCodeRec) then begin
                    InfoEntry2.Reset;
                    InfoEntry2.SetRange("Receipt No.", InfoEntry."Receipt No.");
                    InfoEntry2.SetRange("Transaction Type", InfoEntry."Transaction Type");
                    InfoEntry2.SetRange("Line No.", InfoEntry."Line No.");
                    InfoEntry2.SetRange(Infocode, InfoEntry.Infocode);
                    if InfoEntry2.FindLast then begin
                        InfoEntry."Entry Line No." := InfoEntry2."Entry Line No." + 10000;
                        InfoEntry.Insert;
                    end;
                end else begin
                    InfoEntry2.Get(
                      InfoEntry."Receipt No.", InfoEntry."Transaction Type", InfoEntry."Line No.",
                      InfoEntry.Infocode, InfoEntry."Entry Line No.");
                    InfoEntry2.TransferFields(InfoEntry, false);
                    InfoEntry2.Modify;
                end;
            end;
        end;
        EntryLineNo := InfoEntry."Entry Line No.";
        exit(true);
    end;

    procedure RemoveInfoCode(PosTransLine: Record "LSC POS Trans. Line"; Module: Code[10])
    var
        InfoEntry: Record "LSC POS Trans. Infocode Entry";
        Store: Record "LSC Store";
        DeleteInfoEntry: Boolean;
    begin
        Store.Get(PosSession().StoreNo);
        PosFuncProfile.Get(PosSession().FunctionalityProfileID);
        DeleteInfoEntry := false;
        case Module of
            'MARKUP':
                if InfocodePOSActionExists("LSC Action Trigger"::"Negative Discount Line", POSActionInfocode) then begin
                    gInfoCode.Get(POSActionInfocode);
                    DeleteInfoEntry := true;
                end;
            'MARKDN':
                if InfocodePOSActionExists("LSC Action Trigger"::"Discount Line", POSActionInfocode) then begin
                    gInfoCode.Get(POSActionInfocode);
                    DeleteInfoEntry := true;
                end;
            'NEGSALE':
                if InfocodePOSActionExists("LSC Action Trigger"::"Negative Quantity", POSActionInfocode) then begin
                    gInfoCode.Get(POSActionInfocode);
                    DeleteInfoEntry := true;
                end
        end;

        if DeleteInfoEntry then begin
            InfoEntry.Reset;
            InfoEntry.SetRange("Receipt No.", PosTransLine."Receipt No.");
            InfoEntry.SetRange("Transaction Type", InfoEntry."Transaction Type"::"Sales Entry");
            InfoEntry.SetRange("Line No.", PosTransLine."Line No.");
            InfoEntry.SetRange(Infocode, gInfoCode.Code);
            InfoEntry.DeleteAll;
        end;
    end;

    [Obsolete('This function is not used anymore. Use InfocodePOSActionExists with Enum parameter instead.', '28.0')]
    procedure InfocodePOSActionExists(ActionTrigger: Integer; var InfCode: Code[20]): Boolean
    begin
        exit(InfocodePOSActionExists("LSC Action Trigger".FromInteger(ActionTrigger), InfCode));
    end;

    procedure InfocodePOSActionExists(ActionTrigger: Enum "LSC Action Trigger"; var InfCode: Code[20]): Boolean
    begin
        InfCode := '';
        POSActions.Reset;
        POSActions.SetCurrentKey(Relation, "Relation Code", "Action Trigger", "Data Trigger", "Data ID", "Execution Location", "Sequence No.");
        POSActions.SetRange(POSActions.Active, true);
        POSActions.SetRange(Relation, "LSC Action Relation"::"Func. Profile");
        POSActions.SetRange("Relation Code", PosFuncProfile."Profile ID");
        POSActions.SetRange("Action Trigger", ActionTrigger);
        POSActions.SetRange("Data Trigger", "LSC Data Trigger"::" ");
        POSActions.SetFilter("Data ID", '%1', '');
        POSActions.SetRange("Do Action", "LSC Do Action"::Infocode);
        POSActions.SetFilter("Action ID", '<>%1', '');
        if POSActions.FindFirst() then begin
            InfCode := POSActions."Action ID";
            exit(true);
        end;
        POSActions.SetRange(Relation, "LSC Action Relation"::Global);
        POSActions.SetFilter("Relation Code", '%1', '');
        if POSActions.FindFirst() then begin
            InfCode := POSActions."Action ID";
            exit(true);
        end;
        exit(false);
    end;

    procedure ReturnDataEntryInput(Inp: Text[30]; POSDataEntryType: Record "LSC POS Data Entry Type") NewInput: Text[30]
    var
        BarcodeMask: Record "LSC Barcode Mask";
        BarcodeMaskCharacter: Record "LSC Barcode Mask Character";
        NoSeriesLine: Record "No. Series Line";
        IInput: Integer;
        IMask: Integer;
        IPreFix: Integer;
        Found: Boolean;
        IsHandled: Boolean;
    begin
        NewInput := '';
        if POSDataEntryType."Barcode Mask Entry No" <> 0 then
            if BarcodeMask.Get(POSDataEntryType."Barcode Mask Entry No") then begin
                IInput := StrLen(Inp);
                IMask := StrLen(BarcodeMask.Mask);
                if (IInput = IMask) then begin
                    IPreFix := StrLen(BarcodeMask.Prefix);
                    if BarcodeMask.Prefix = CopyStr(Inp, 1, IPreFix) then
                        while IInput > 0 do begin
                            BarcodeMaskCharacter.SetRange(Character, CopyStr(BarcodeMask.Mask, IMask, 1));
                            if BarcodeMaskCharacter.FindFirst() then
                                if BarcodeMaskCharacter."Character Type" = BarcodeMaskCharacter."Character Type"::"Data Entry" then
                                    NewInput := CopyStr(Inp, IInput, 1) + NewInput;
                            IInput := IInput - 1;
                            IMask := IMask - 1;
                        end;
                end;
            end;
        if (POSDataEntryType.Numbering = POSDataEntryType.Numbering::Automatic) or (POSDataEntryType.Numbering = POSDataEntryType.Numbering::None) then begin
            OnBeforeCheckZeroInBarcode(POSDataEntryType, BarcodeMask, NewInput, IsHandled);
            if IsHandled then
                exit(NewInput);
            NewInput := DelChr(NewInput, '<', '0');
        end else begin
            if POSDataEntryType.Numbering = POSDataEntryType.Numbering::"No. Series" then begin
                NoSeriesLine.SetRange("Series Code", POSDataEntryType."No. Series Code");
                Found := false;
                if NoSeriesLine.FindSet() then
                    repeat
                        if (NewInput >= NoSeriesLine."Starting No.") and
                           ((NewInput <= NoSeriesLine."Ending No.") or (NoSeriesLine."Ending No." = ''))
                        then begin
                            Found := true;
                            if StrLen(DelChr(NewInput, '<', '0')) < StrLen(NoSeriesLine."Starting No.") then
                                NewInput :=
                                  CopyStr(NewInput, StrLen(NewInput) - StrLen(NoSeriesLine."Starting No.") + 1,
                                  StrLen(NoSeriesLine."Starting No."))
                            else
                                NewInput := DelChr(NewInput, '<', '0');
                        end;
                    until (NoSeriesLine.Next = 0) or Found;
            end;
        end;
    end;

    procedure ViewVoucherEntries(VoucherNo: Code[20]; var ErrorText: Text): Boolean
    begin
        exit(ViewVoucherEntries(VoucherNo, 0, ErrorText));
    end;

    procedure ViewVoucherEntries(VoucherNo: Code[20]; Pin: Integer; var ErrorText: Text): Boolean
    var
        PosCtrl: Codeunit "LSC POS Control Interface";
        VoucherEntry: Record "LSC Voucher Entries";
        Lookup: Record "LSC POS Lookup";
        POSTransLine: Record "LSC POS Trans. Line";
        DummyFlowFieldBuffer: Record "LSC FlowField Buffer" temporary;
        TmpVoucherEntry: Record "LSC Voucher Entries" temporary;
        RecRef: RecordRef;
        Text041: Label 'No Voucher Entries exist.';
    begin
        if PosSession().FunctionalityProfile."TS Data Entries" then begin
            if not POSTransactionServiceUtility().GetOpenVoucherEntry(VoucherNo, Pin, TmpVoucherEntry, ErrorText) then
                exit(false);
        end else begin
            VoucherEntry.SetRange("Voucher No.", VoucherNo);
            if VoucherEntry.FindSet then
                repeat
                    TmpVoucherEntry.Init;
                    TmpVoucherEntry := VoucherEntry;
                    TmpVoucherEntry.Insert;
                until VoucherEntry.Next = 0;
        end;

        if TmpVoucherEntry.Count <= 0 then begin
            ErrorText := Text041;
            exit(false);
        end;

        RecRef.GetTable(TmpVoucherEntry);

        if PosSession().GetPosLookupRec(Format("LSC POS Lookup Id"::VOUCHERS), Lookup) then begin
            PosCtrl.Lookup(Lookup, '', POSTransLine, PosSession().MgrKey, '', RecRef, DummyFlowFieldBuffer);
        end;

        exit(true);
    end;

    procedure ViewDataEntryBalance(DataEntryType: Code[20]; DataEntryNo: Code[20]; var TsError: Integer; var Balance: Decimal; var ExpirationDate: Date; var ErrorText: Text): Boolean
    begin
        exit(ViewDataEntryBalance(DataEntryType, DataEntryNo, TsError, Balance, ExpirationDate, ErrorText, 0));
    end;

    procedure ViewDataEntryBalance(DataEntryType: Code[20]; DataEntryNo: Code[20]; var TsError: Integer; var Balance: Decimal; var ExpirationDate: Date; var ErrorText: Text; Pin: Integer): Boolean
    var
        Store: Record "LSC Store";
        DataEntry: Record "LSC POS Data Entry";
        POSDataEntryType: Record "LSC POS Data Entry Type";
        CurrencyFactor: Decimal;
        HasExpired, IsHandled, ReturnValue : Boolean;
        Text042: Label 'No Data Entries exist.';
    begin
        Store.Get(PosSession().StoreNo);
        PosFuncProfile.Get(PosSession().FunctionalityProfileID);
        OnBeforeViewDataEntryBalance(DataEntryType, DataEntryNo, TsError, Balance, ExpirationDate, ErrorText, IsHandled, ReturnValue);
        if IsHandled then
            exit(ReturnValue);

        if PosFuncProfile."TS Data Entries" then begin
            if not (POSTransactionServiceUtility().GetDataEntryBalance(DataEntryType, DataEntryNo, TsError, Balance, ExpirationDate, ErrorText, Pin)) then
                exit(false);
        end else begin
            DataEntry.SetRange("Entry Type", DataEntryType);
            DataEntry.SetRange("Entry Code", DataEntryNo);
            if DataEntry.FindSet then begin
                ExpirationDate := 0D;
                repeat
                    HasExpired := false;
                    if (DataEntry."Expiring Date" <> 0D) and (DataEntry."Expiring Date" < Today) then
                        HasExpired := true;
                    POSDataEntryType.Get(DataEntry."Entry Type");
                    if POSDataEntryType."Create Voucher Entry" then begin
                        DataEntry.CalcFields("Voucher Remaining Amount");
                        Balance := DataEntry."Voucher Remaining Amount";
                    end else begin
                        if (not DataEntry.Applied) and (not HasExpired) then
                            Balance += DataEntry.Amount - DataEntry."Applied Amount";
                    end;

                    if DataEntry."Currency Code" <> '' then
                        CurrencyFactor := GetCurrencyFactor(DataEntry."Currency Code", Store."No.")
                    else
                        CurrencyFactor := GetCurrencyFactor(GetCurrencyDataEntry(DataEntry."Created in Store No."), Store."No.");
                    Balance := Round(Balance * CurrencyFactor, PosFuncProfile."Amount Rounding to");

                    if (DataEntry."Expiring Date" < ExpirationDate) or (ExpirationDate = 0D) then
                        ExpirationDate := DataEntry."Expiring Date";
                until DataEntry.Next = 0;
            end else begin
                ErrorText := Text042;
                exit(false);
            end;
        end;
        OnAfterViewDataEntryBalance(DataEntryType, DataEntryNo, Balance, ExpirationDate, ErrorText);
        exit(true);
    end;

    internal procedure CloseExpiredEntries(EntryType: Code[20])
    var
        DataEntryType: Record "LSC POS Data Entry Type";
        DataEntry: Record "LSC POS Data Entry";
        DataEntry2: Record "LSC POS Data Entry";
        VoucherEntries: Record "LSC Voucher Entries";
        VoucherEntries2: Record "LSC Voucher Entries";
        StatWin: Dialog;
        CurrRecCount: Integer;
        MacRecCount: Integer;
        lText001: Label 'Expired';
        lText002: Label 'Close Expired Entries';
        lText003: Label 'Entry Type #2####################\';
        lText004: Label 'Entry Code #3####################\\';
    begin
        DataEntryType.Get(EntryType);

        if GuiAllowed then begin
            StatWin.Open('#1###############################\' +
                         lText003 +
                         lText004 +
                         '@4@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@');
            StatWin.Update(1, lText002);
            StatWin.Update(2, EntryType);
        end;

        DataEntry.Reset;
        DataEntry.SetCurrentKey("Entry Type", Applied);
        DataEntry.SetRange("Entry Type", EntryType);
        DataEntry.SetRange(Applied, false);
        CurrRecCount := 0;
        MacRecCount := DataEntry.Count;
        if DataEntry.FindSet() then
            repeat
                CurrRecCount := CurrRecCount + 1;
                if GuiAllowed then begin
                    if (CurrRecCount = 1) or (CurrRecCount mod 10 = 0) then begin
                        StatWin.Update(3, DataEntry."Entry Code");
                        StatWin.Update(4, Round(CurrRecCount / MacRecCount * 10000, 1.0, '<'));
                    end;
                end;

                if (DataEntry."Expiring Date" <> 0D) and (DataEntry."Expiring Date" < Today()) then begin
                    DataEntry.CalcFields("Voucher Remaining Amount");
                    DataEntry2.Get(DataEntry."Entry Type", DataEntry."Entry Code");
                    DataEntry2."Applied Amount" := DataEntry2.Amount;
                    DataEntry2.Applied := DataEntry2."Applied Amount" = DataEntry2.Amount;
                    DataEntry2."Applied by Receipt No." := lText001;
                    DataEntry2."Date Applied" := Today();
                    DataEntry2.Modify(true);
                    if DataEntryType."Create Voucher Entry" then begin
                        VoucherEntries.Reset;
                        VoucherEntries.SetCurrentKey("Voucher No.", "Entry Type", Voided);
                        VoucherEntries.SetRange("Voucher No.", DataEntry."Entry Code");
                        VoucherEntries.SetRange("Entry Type", VoucherEntries."Entry Type"::Issued);
                        VoucherEntries.SetRange(Voided, false);
                        VoucherEntries.SetRange("Voucher Type", DataEntryType.Code);
                        if VoucherEntries.FindFirst() then begin
                            VoucherEntries2.Init;
                            VoucherEntries2."Voucher No." := VoucherEntries."Voucher No.";
                            VoucherEntries2."Voucher Type" := DataEntryType.Code;
                            VoucherEntries2."Store No." := VoucherEntries."Store No.";
                            VoucherEntries2."POS Terminal No." := VoucherEntries."POS Terminal No.";
                            VoucherEntries2."Transaction No." := VoucherEntries."Transaction No.";
                            VoucherEntries2."Line No." := VoucherEntries."Line No.";
                            VoucherEntries2."Receipt Number" := DataEntry2."Applied by Receipt No.";
                            VoucherEntries2.Unposted := false;
                            VoucherEntries2."Entry Type" := VoucherEntries."Entry Type"::Redemption;
                            VoucherEntries2.Date := DataEntry2."Date Applied";
                            VoucherEntries2.Time := Time;
                            VoucherEntries2.Amount := -DataEntry."Voucher Remaining Amount";
                            VoucherEntries2.Voided := false;
                            VoucherEntries2."Remaining Amount Now" := 0;
                            VoucherEntries2."Write Off Amount" := DataEntry."Voucher Remaining Amount";
                            if DataEntry."Currency Code" <> '' then
                                VoucherEntries2."Currency Code" := DataEntry."Currency Code"
                            else
                                VoucherEntries2."Currency Code" := GetCurrencyDataEntry(VoucherEntries."Store No.");
                            VoucherEntries2."Store Currency Code" := GetCurrencyDataEntry(VoucherEntries."Store No.");
                            VoucherEntries2."Currency Factor" := 1;
                            VoucherEntries2."Amount In Store Currency" := VoucherEntries2.Amount;
                            VoucherEntries2.Insert(true);
                        end;
                    end;
                end;
            until DataEntry.Next = 0;

        if GuiAllowed then
            StatWin.Close;
    end;

    internal procedure GetCrossSellingItems(pItemNo: Code[20]; var pCrossSellingItemBuffer: Record "LSC WI Item With Daily Updates" temporary)
    var
        SpecificInfocode: Record "LSC Table Specific Infocode";
    begin
        SpecificInfocode.Reset;
        SpecificInfocode.SetRange("Table ID", Database::Item);
        SpecificInfocode.SetRange(Value, pItemNo);
        SpecificInfocode.SetRange("Usage Category", SpecificInfocode."Usage Category"::"Cross-selling");
        if SpecificInfocode.FindSet then
            repeat
                InsertCrossSellingItems(SpecificInfocode."Infocode Code", pCrossSellingItemBuffer);
            until SpecificInfocode.Next = 0;
    end;

    local procedure InsertCrossSellingItems(pInfocode: Code[20]; var pCrossSellingItemBuffer: Record "LSC WI Item With Daily Updates" temporary)
    var
        Infocode: Record "LSC Infocode";
        InfoSubcode: Record "LSC Information Subcode";
    begin
        if Infocode.Get(pInfocode) then begin
            InfoSubcode.SetRange(Code, Infocode.Code);
            if InfoSubcode.FindSet then
                repeat
                    if InfoSubcode."Trigger Function" = InfoSubcode."Trigger Function"::Infocode then begin
                        InsertCrossSellingItems(InfoSubcode."Trigger Code", pCrossSellingItemBuffer);
                    end else
                        if InfoSubcode."Trigger Function" = InfoSubcode."Trigger Function"::Item then begin
                            if not pCrossSellingItemBuffer.Get(InfoSubcode."Trigger Code") then begin
                                pCrossSellingItemBuffer.Init;
                                pCrossSellingItemBuffer."Item No." := InfoSubcode."Trigger Code";
                                pCrossSellingItemBuffer.Insert;
                            end;
                        end;
                until InfoSubcode.Next = 0;
        end;
    end;

    local procedure TypeSelection(var Input: Text; var ErrorTxt: Text; var SubCodeRec: Record "LSC Information Subcode"; var InfoCodeRec: Record "LSC Infocode"): Boolean
    var
        IsHandled: Boolean;
        ReturnValue: Boolean;
        Text015: Label 'Max. length for subcode is 20';
        Text016: Label 'Subcode not defined for this infocode';
    begin
        OnBeforeTypeSelection(Input, SubCodeRec, InfoCodeRec, ErrorTxt, IsHandled, ReturnValue);
        If IsHandled then
            exit(ReturnValue);
        if StrLen(Input) > 20 then begin
            ErrorTxt := Text015;
            exit(false);
        end;
        SubCodeRec.SetRange(Code, InfoCodeRec.Code);
        SubCodeRec.SetRange(Subcode, Input);
        if not SubCodeRec.FindFirst() then begin
            ErrorTxt := Text016;
            exit(false);
        end;
        ReturnValue := true;
        OnAfterTypeSelection(Input, SubCodeRec, InfoCodeRec, ErrorTxt, ReturnValue);
        exit(ReturnValue)
    end;

    local procedure TypeNumericInput(Input: Text; InfoCodeRec: Record "LSC Infocode"; ErrorTxt: Text): Boolean
    var
        Dec: Decimal;
        IsHandled: Boolean;
        ReturnValue: Boolean;
        Text018: Label 'Invalid value in numeric data';
        Text019: Label 'Min. value for this infocode is %1';
    begin
        OnBeforeTypeNumericInput(Input, Dec, InfoCodeRec, ErrorTxt, IsHandled, ReturnValue);
        If IsHandled then
            exit(ReturnValue);
        if not Evaluate(Dec, Input) then begin
            ErrorTxt := Text018;
            exit(false)
        end
        else begin
            if (InfoCodeRec."Min. Value" > Dec) and (InfoCodeRec."Min. Value" <> 0) then begin
                ErrorTxt := StrSubstNo(Text019, InfoCodeRec."Min. Value");
                exit(false);
            end;
            if (InfoCodeRec."Max. Value" < Dec) and (InfoCodeRec."Max. Value" <> 0) then begin
                ErrorTxt := StrSubstNo(Text020, InfoCodeRec."Max. Value");
                exit(false);
            end;
        end;
        OnAfterTypeNumericInput(Input, Dec, InfoCodeRec, ErrorTxt);
        exit(true);
    end;

    local procedure TypeItemInput(Input: Text; ErrorTxt: Text): Boolean
    var
        Item: Record Item;
        IsHandled: Boolean;
        ReturnValue: Boolean;
        Text021: Label 'Max. length for Item no. is 20';
        Text022: Label 'Item not on file';
    begin
        OnBeforeTypeItemInput(Input, Item, ErrorTxt, IsHandled, ReturnValue);
        If IsHandled then
            exit(ReturnValue);
        if StrLen(Input) > 20 then begin
            ErrorTxt := Text021;
            exit(false);
        end;
        if not Item.Get(Input) then begin
            ErrorTxt := Text022;
            exit(false);
        end;
        OnAfterTypeItemInput(Input, Item, ErrorTxt);
        exit(true);
    end;

    local procedure TypeCustomerInput(Input: Text; ErrorTxt: Text): Boolean
    var
        Customer: Record Customer;
        IsHandled: Boolean;
        ReturnValue: Boolean;
        Text023: Label 'Max. length for Customer no. is 20';
        Text024: Label 'Customer not on file';
    begin
        OnBeforeTypeCustomerInput(Input, Customer, ErrorTxt, IsHandled, ReturnValue);
        If IsHandled then
            exit(ReturnValue);
        if StrLen(Input) > 20 then begin
            ErrorTxt := Text023;
            exit(false);
        end;
        if not Customer.Get(Input) then begin
            ErrorTxt := Text024;
            exit(false);
        end;
        OnAfterTypeCustomerInput(Input, Customer, ErrorTxt);
        exit(true);
    end;

    local procedure TypeStaffInput(Input: Text; ErrorTxt: Text): Boolean
    var
        Staff: Record "LSC Staff";
        IsHandled: Boolean;
        ReturnValue: Boolean;
        Text025: Label 'Max. length for Staff no. is 20';
        Text026: Label 'Staff not on file';
    begin
        OnBeforeTypeStaffInput(Input, Staff, ErrorTxt, IsHandled, ReturnValue);
        If IsHandled then
            exit(ReturnValue);
        if StrLen(Input) > 20 then begin
            ErrorTxt := Text025;
            exit(false);
        end;
        if not Staff.Get(Input) then begin
            ErrorTxt := Text026;
            exit(false);
        end;
        OnAfterTypeStaffInput(Input, Staff, ErrorTxt);
        exit(true);
    end;

    local procedure TypeCreateDataEntry(var Input: Text; MgrKeyActive: Boolean; Training: Boolean; var TSError: Boolean; var Line: Record "LSC Pos Trans. Line"; var Trans: Record "LSC POS Transaction"; var InfoCodeRec: Record "LSC Infocode"; var ErrorTxt: Text): Boolean
    var
        BarcodeMaskRec: Record "LSC Barcode Mask";
        InitEntryLoc: Record "LSC Initial Entry No. in Loc.";
        DataEntryType: Record "LSC POS Data Entry Type";
        DataEntry: Record "LSC POS Data Entry";
        VoucherEntries: Record "LSC Voucher Entries";
        NoSeries: Codeunit "No. Series";
        NextCode: Code[20];
        NumSer: Code[10];
        RefillCurrencyCode: Code[10];
        NewInput: Text;
        RefillCurrencyFactor: Decimal;
        VoucherRemainingAmount: Decimal;
        RLineAmount: Decimal;
        RLineAmountBefore: Decimal;
        IsHandled: Boolean;
        ReturnValue: Boolean;
        Text027: Label 'Appl. Entry already exists';
        Text028: Label 'Amount is not the same as in the appl. entry';
    begin
        ErrorTxt := '';
        OnBeforeTypeCreateDataEntryV2(Input, NewInput, MgrKeyActive, Training, RLineAmount, NextCode, NumSer, TSError, VoucherRemainingAmount, VoucherEntries, Line, Trans, BarcodeMaskRec, DataEntry, DataEntryType, InfoCodeRec, ErrorTxt, IsHandled, ReturnValue);
        If IsHandled then
            exit(ReturnValue);
        if Training then
            exit(true);
        if Trans."Sale Is Return Sale" then
            RLineAmount := -Line.Amount
        else
            RLineAmount := Line.Amount;
        if Line."Entry Type" = Line."Entry Type"::Payment then
            RLineAmount := -RLineAmount;
        if Line."Line No." = 0 then
            RLineAmount := 0;
        DataEntryType.Get(InfoCodeRec."Data Entry Type");

        IsHandled := false;
        ErrorTxt := '';
        OnBeforeCheckBarcodeMaskTypeCreateDataEntry(InfocodeRec, DataEntryType, Input, BarcodeMaskRec, ErrorTxt, IsHandled);
        if IsHandled and (ErrorTxt <> '') then
            exit(false);
        if not IsHandled then begin
            BarcodeMaskRec.SetRange("Entry No.", DataEntryType."Barcode Mask Entry No");
            if BarcodeMaskRec.FindFirst then begin
                BarcodeMaskRec.CalcFields(Length);
                if StrLen(Input) > BarcodeMaskRec.Length then begin
                    ErrorTxt := StrSubstNo(Text020, BarcodeMaskRec.Length);
                    exit(false);
                end;
            end;
        end;
        if Input = '' then begin
            case DataEntryType.Numbering of
                DataEntryType.Numbering::"No. Series":
                    if DataEntryType."No. Series Code" <> '' then begin
                        NextCode := NoSeries.GetNextNo(DataEntryType."No. Series Code", 0D);
                        Input := NextCode;
                    end;
                DataEntryType.Numbering::Automatic:
                    begin
                        DataEntry.SetRange("Entry Type", DataEntryType.Code);
                        DataEntry.SetCurrentKey(SystemCreatedAt);
                        DataEntry.SetAscending(SystemCreatedAt, true);
                        if DataEntry.FindLast() then
                            Input := IncStr(DataEntry."Entry Code")
                        else
                            Input := Format(InitEntryLoc.GetPOSInitEntryNo(Database::"LSC POS Data Entry", Line."Store No.", Line."POS Terminal No."));
                    end;
            end;
            OnAfterDataEntryNewInputGenerated(Input, InfocodeRec, DataEntryType, DataEntry, BarcodeMaskRec, Trans, Line);
        end;

        TSError := false;
        if PosFuncProfile."TS Data Entries" then begin
            if POSTransactionServiceUtility().GetDataEntry2(DataEntryType.Code, Input, DataEntry, ErrorTxt) then begin
                if (DataEntry."Reserverd By POS No." <> '') and (DataEntry."Reserverd By POS No." <> PosSession().TerminalNo) then begin
                    ErrorTxt := StrSubstNo(GTSReservered, DataEntry."Reserverd By POS No.");
                    TSError := true;
                    exit(false);
                end;
                DataEntry."Reserverd By POS No." := PosSession().TerminalNo;
                if PosFuncProfile."Reserve Data Entry by POS" then
                    if not POSTransactionServiceUtility().UpdateDataEntry(DataEntry, ErrorTxt) then begin
                        TSError := true;
                        if (ErrorTxt <> '') and (not MgrKeyActive or DataEntryType.Refill) then
                            exit(false);
                    end;
            end
            else begin
                NewInput := ReturnDataEntryInput(Input, DataEntryType);
                if NewInput <> '' then
                    Input := NewInput;

                ErrorTxt := PosSession().GetValue("LSC POS Tag"::TS_ERROR);
                if (ErrorTxt <> '') and (not MgrKeyActive or DataEntryType.Refill) then
                    exit(false);
            end;
        end;

        IsHandled := false;
        OnAfterTSDataEntries_TypeCreateDataEntry(Input, InfocodeRec, DataEntryType, DataEntry, Trans, Line, RLineAmount, ErrorTxt, IsHandled, ReturnValue);
        if IsHandled then
            exit(ReturnValue);

        if DataEntry.Get(DataEntryType.Code, Input) then begin
            if (DataEntryType.Refill) and (DataEntry."Expiring Date" = 0D) then begin
                DataEntry."Entry Type" := DataEntryType.Code;
                DataEntry."Entry Code" := Input;
                RefillCurrencyCode := '';
                RLineAmountBefore := RLineAmount;
                if DataEntry."Currency Code" <> GetCurrencyDataEntry(Trans."Store No.") then begin
                    RefillCurrencyFactor := GetCurrencyFactor(DataEntry."Currency Code", Trans."Store No.");
                    RLineAmount := Round(RLineAmount / RefillCurrencyFactor, PosFuncProfile."Amount Rounding to");
                    RefillCurrencyCode := GetCurrencyDataEntry(Trans."Store No.");
                end;
                DataEntry.Amount := DataEntry.Amount + RLineAmount;
                DataEntry."Created by Receipt No." := Line."Receipt No.";
                DataEntry."Created by Line No." := Line."Line No.";
                DataEntry.Applied := false;
                DataEntry."Applied by Receipt No." := '';
                DataEntry."Applied by Line No." := 0;
                DataEntry."Date Applied" := 0D;
                DataEntry."Date Created" := Trans."Original Date";
                DataEntry."Created in Store No." := Trans."Store No.";
                if DataEntryType."Expiration Policy" then
                    DataEntry."Expiring Date" := CalcDate(DataEntryType."Expiration Formula", DataEntry."Date Created");
                DataEntry.Modify(true);
                DataEntry.CalcFields("Voucher Remaining Amount");
                VoucherRemainingAmount := DataEntry."Voucher Remaining Amount";
            end else begin
                if DataEntry."Created by Receipt No." <> '' then begin
                    ErrorTxt := Text027;
                    exit(false);
                end;
                if DataEntryType."Check Amount" and (DataEntry."Applied Amount" <> RLineAmount) then begin
                    ErrorTxt := Text028;
                    exit(false);
                end;
                DataEntry.Amount := RLineAmount;
                DataEntry."Created by Receipt No." := Line."Receipt No.";
                DataEntry."Created by Line No." := Line."Line No.";
                DataEntry."Date Created" := Trans."Original Date";
                DataEntry."Created in Store No." := Trans."Store No.";
                DataEntry.Modify(true);
                DataEntry.CalcFields("Voucher Remaining Amount");
                VoucherRemainingAmount := DataEntry."Voucher Remaining Amount";
            end;
        end
        else begin
            DataEntry."Entry Type" := DataEntryType.Code;
            DataEntry."Entry Code" := Input;
            DataEntry.Amount := RLineAmount;
            DataEntry.Unposted := true;
            DataEntry."Applied Amount" := 0;
            DataEntry."Created by Receipt No." := Line."Receipt No.";
            DataEntry."Created by Line No." := Line."Line No.";
            DataEntry.Applied := false;
            DataEntry."Applied by Receipt No." := '';
            DataEntry."Applied by Line No." := 0;
            DataEntry."Date Applied" := 0D;
            DataEntry."Date Created" := Trans."Original Date";
            DataEntry."Created in Store No." := Trans."Store No.";
            if DataEntryType."Expiration Policy" then
                DataEntry."Expiring Date" := CalcDate(DataEntryType."Expiration Formula", DataEntry."Date Created");
            DataEntry."Currency Code" := GetCurrencyDataEntry(Trans."Store No.");
            DataEntry.Insert(true);
            DataEntry.CalcFields("Voucher Remaining Amount");
            VoucherRemainingAmount := DataEntry."Voucher Remaining Amount";
        end;
        if DataEntryType."Create Voucher Entry" then begin
            VoucherEntries.Init;
            VoucherEntries."Voucher No." := Input;
            VoucherEntries."Voucher Type" := DataEntryType.Code;
            VoucherEntries."Store No." := Trans."Store No.";
            VoucherEntries."POS Terminal No." := Trans."POS Terminal No.";
            VoucherEntries."Transaction No." := 0;
            VoucherEntries."Line No." := Line."Line No.";
            VoucherEntries."Receipt Number" := Line."Receipt No.";
            VoucherEntries.Unposted := true;
            VoucherEntries."Entry Type" := VoucherEntries."Entry Type"::Issued;
            VoucherEntries.Date := Trans."Original Date";
            VoucherEntries.Time := Time;
            VoucherEntries.Amount := RLineAmount;
            VoucherEntries.Voided := false;
            VoucherEntries."Remaining Amount Now" := VoucherRemainingAmount + RLineAmount;
            if DataEntry."Currency Code" <> '' then
                VoucherEntries."Currency Code" := DataEntry."Currency Code"
            else
                VoucherEntries."Currency Code" := GetCurrencyDataEntry(Trans."Store No.");
            VoucherEntries."Store Currency Code" := GetCurrencyDataEntry(Trans."Store No.");
            VoucherEntries."Currency Factor" := 1;
            VoucherEntries."Amount In Store Currency" := RLineAmount;
            if DataEntryType.Refill and (RefillCurrencyCode <> '') then begin
                VoucherEntries."Currency Factor" := RefillCurrencyFactor;
                VoucherEntries."Amount In Store Currency" := RLineAmountBefore;
            end;
            VoucherEntries.Insert(true);
        end;
        OnAfterTypeCreateDataEntry(Input, NewInput, MgrKeyActive, Training, RLineAmount, NextCode, NumSer, TSError, VoucherRemainingAmount, VoucherEntries, Line, Trans, BarcodeMaskRec, DataEntry, DataEntryType, InfoCodeRec, ErrorTxt);
        exit(true);
    end;

    local procedure TypeApplyToEntry(var Input: Text; MgrKeyActive: Boolean; Training: Boolean; var TSError: Boolean; var Line: Record "LSC Pos Trans. Line"; var Trans: Record "LSC POS Transaction"; var InfoCodeRec: Record "LSC Infocode"; var ErrorTxt: Text; PinNumber: Integer): Boolean
    var
        DataEntryType: Record "LSC POS Data Entry Type";
        DataEntry: Record "LSC POS Data Entry";
        locDataEntry: Record "LSC POS Data Entry";
        POSTransInfocdeEntryVouchers: Record "LSC POS Trans. Infocode Entry";
        VoucherEntries: Record "LSC Voucher Entries";
        POSTransaction: Codeunit "LSC POS Transaction";
        POSLINES: Codeunit "LSC POS Trans. Lines";
        NewInput: Text;
        RLineAmount: Decimal;
        RLineAmountBefore: Decimal;
        VoucherRemainingAmount: Decimal;
        CurrencyFactor: Decimal;
        VoucherRemainingAmountBefore: Decimal;
        IsHandled, ReturnValue, OneTimeRedemption, SkipCheck : Boolean;
        Text030: Label 'Amount %1 does not match';
        Text034: Label 'Balance is not sufficient, current balance is %1 and will be added to the transaction';
        Text035: Label 'Current balance is 0, Press Back to cancel';
        Text029: Label 'Entry %1 %2 not found';
        Text031: Label 'Entry %1 %2 has already been applied';
        Text036: Label 'Application entries can not be issued\and applied within same sale';
        Text043: Label '%1 %2 has expired';
        Text044: Label 'Input to large.';
        Text045: Label 'This data entry/voucher entry is blocked for use in POS.';
        DataEntryUnposted: Label '%1 %2 is unposted';
    begin
        OnBeforeTypeApplyToEntryV2(Input, MgrKeyActive, Training, TSError, Line, Trans, InfoCodeRec, ErrorTxt, IsHandled, ReturnValue);
        If IsHandled then
            exit(ReturnValue);
        if Training then
            exit(true);
        if 20 < StrLen(Input) then begin
            ErrorTxt := Text044;
            exit(false);
        end;
        if Trans."Sale Is Return Sale" then
            RLineAmount := Line.Amount
        else
            RLineAmount := -Line.Amount;
        if Line."Entry Type" = Line."Entry Type"::Payment then
            RLineAmount := -RLineAmount;
        if Line."Line No." = 0 then
            RLineAmount := 0;
        DataEntryType.Get(InfoCodeRec."Data Entry Type");
        TSError := false;
        if PosFuncProfile."TS Data Entries" then begin
            if DataEntry.Get(DataEntryType.Code, Input) then
                locDataEntry := DataEntry;
            if POSTransactionServiceUtility().GetDataEntry2(DataEntryType.Code, Input, DataEntry, ErrorTxt) then begin
                if not MgrKeyActive and (DataEntry."Reserverd By POS No." <> '') and
                                        (DataEntry."Reserverd By POS No." <> PosSession().TerminalNo) then begin
                    ErrorTxt := StrSubstNo(GTSReservered, DataEntry."Reserverd By POS No.");
                    TSError := true;
                    exit(false);
                end;
                if DataEntry."Reserverd By POS No." = PosSession().TerminalNo then
                    if (DataEntryType."Data Entry Only Allowed") and (locDataEntry.Applied) and
                      (not DataEntryType."Create Voucher Entry") then begin
                        ErrorTxt := StrSubstNo(Text031, InfoCodeRec."Data Entry Type", Input);
                        exit(false);
                    end;
                DataEntry."Reserverd By POS No." := PosSession().TerminalNo;

                if PosFuncProfile."Reserve Data Entry by POS" then
                    if not POSTransactionServiceUtility().UpdateDataEntry(DataEntry, ErrorTxt) then begin
                        TSError := true;
                        if (ErrorTxt <> '') and (not MgrKeyActive or DataEntryType.Refill) then
                            exit(false);
                    end;
            end
            else begin
                NewInput := ReturnDataEntryInput(Input, DataEntryType);
                if NewInput <> '' then begin
                    Input := NewInput;
                    if DataEntry.Get(DataEntryType.Code, Input) then
                        locDataEntry := DataEntry;
                end;
                if (ErrorTxt <> '') and not MgrKeyActive then
                    exit(false);
            end;

            IF DataEntry."Entry Code" = '' THEN BEGIN
                locDataEntry.CALCFIELDS("Voucher Remaining Amount");
                VoucherRemainingAmount := locDataEntry."Voucher Remaining Amount";
            END ELSE
                VoucherRemainingAmount := DataEntry."Voucher Remaining Amount";

            POSTransInfocdeEntryVouchers.Reset;
            POSTransInfocdeEntryVouchers.SetCurrentKey("Receipt No.", Infocode, "Transaction Type", "Line No.");
            POSTransInfocdeEntryVouchers.SetRange("Receipt No.", Line."Receipt No.");
            POSTransInfocdeEntryVouchers.SetRange(Infocode, InfoCodeRec.Code);
            POSTransInfocdeEntryVouchers.SetRange(Information, Input);
            POSTransInfocdeEntryVouchers.SetRange("Source Code", Line.Number);
            POSTransInfocdeEntryVouchers.SetFilter("Line No.", '<>%1', Line."Line No.");

            POSTransInfocdeEntryVouchers.SetFilter(Status, '<>%1', POSTransInfocdeEntryVouchers.Status::Voided);

            if POSTransInfocdeEntryVouchers.FindSet then
                repeat
                    VoucherRemainingAmount := VoucherRemainingAmount - POSTransInfocdeEntryVouchers.Amount;
                until POSTransInfocdeEntryVouchers.Next = 0;
        end;
        if not DataEntry.Get(DataEntryType.Code, Input) then begin
            NewInput := ReturnDataEntryInput(Input, DataEntryType);
            if NewInput <> '' then
                Input := NewInput;
        end;
        if not DataEntry.Get(DataEntryType.Code, Input) then begin
            if (DataEntryType."Data Entry Only Allowed") and (not PosFuncProfile."TS Data Entries" or not MgrKeyActive) then begin
                ErrorTxt := StrSubstNo(Text029, InfoCodeRec."Data Entry Type", Input);
                exit(false);
            end;
            DataEntry."Entry Type" := DataEntryType.Code;
            DataEntry."Entry Code" := Input;
            DataEntry."Applied Amount" := RLineAmount;
            DataEntry.Amount := 0;
            DataEntry."Created by Receipt No." := '';
            DataEntry."Created by Line No." := 0;
            DataEntry.Applied := true;
            DataEntry."Applied by Receipt No." := Line."Receipt No.";
            DataEntry."Applied by Line No." := Line."Line No.";
            DataEntry."Date Applied" := Trans."Original Date";
            DataEntry."Currency Code" := GetCurrencyDataEntry(Trans."Store No.");
            DataEntry.Unposted := true;
            DataEntry.Insert(true);
            if DataEntryType."Create Voucher Entry" then begin
                VoucherEntries.Init;
                VoucherEntries."Voucher No." := Input;
                VoucherEntries."Voucher Type" := DataEntryType.Code;
                VoucherEntries."Store No." := Trans."Store No.";
                VoucherEntries."POS Terminal No." := Trans."POS Terminal No.";
                VoucherEntries."Transaction No." := 0;
                VoucherEntries."Line No." := Line."Line No.";
                VoucherEntries."Receipt Number" := Line."Receipt No.";
                VoucherEntries.Unposted := true;
                VoucherEntries."Entry Type" := VoucherEntries."Entry Type"::Redemption;
                VoucherEntries.Date := Trans."Original Date";
                VoucherEntries.Time := Time;
                VoucherEntries.Amount := -RLineAmount;
                VoucherEntries.Voided := false;
                VoucherEntries."Remaining Amount Now" := VoucherRemainingAmount - RLineAmount;
                if DataEntry."Currency Code" <> '' then
                    VoucherEntries."Currency Code" := DataEntry."Currency Code"
                else
                    VoucherEntries."Currency Code" := GetCurrencyDataEntry(Trans."Store No.");
                VoucherEntries."Store Currency Code" := GetCurrencyDataEntry(Trans."Store No.");
                VoucherEntries."Currency Factor" := 1;
                VoucherEntries."Amount In Store Currency" := -RLineAmount;
                OnBeforeVoucherEntriesInsert(VoucherEntries);
                VoucherEntries.Insert(true);
            end;
        end
        else begin
            if DataEntryType."Use PIN" then
                if (DataEntry.PIN <> 0) and (PinNumber = 0) then begin
                    ErrorTxt := Format("LSC Data Entry Pin Status"::"Missing Pin");
                    exit(false);
                end else
                    if (DataEntry.PIN <> 0) and (DataEntry.PIN <> PinNumber) then begin
                        ErrorTxt := Format("LSC Data Entry Pin Status"::"Wrong Pin");
                        POSLINES.DelRecord(Line);
                        POSLINES.DeleteLinkedLines(Line."Line No.");

                        Line.Reset;
                        Line.SetRange("Receipt No.", Trans."Receipt No.");
                        if Line.FindLast then
                            POSLINES.GetCurrentLine(Line);
                        POSTransaction.SetFunctionMode(Format("LSC POS Command"::PAYMENT));
                        POSTransaction.ClearInput();
                        POSTransaction.ErrorBeep(ErrorTxt);
                        exit(false);
                    end else
                        ErrorTxt := '';

            if DataEntry.Unposted then begin
                ErrorTxt := StrSubstNo(DataEntryUnposted, InfoCodeRec."Data Entry Type", Input);
                exit(false)
            end;
            if PosFuncProfile."TS Data Entries" then
                DataEntry."Voucher Remaining Amount" := VoucherRemainingAmount
            else
                DataEntry.CalcFields("Voucher Remaining Amount");

            VoucherRemainingAmountBefore := DataEntry."Voucher Remaining Amount";
            CurrencyFactor := GetCurrencyFactor(DataEntry."Currency Code", Trans."Store No.");

            DataEntry."Voucher Remaining Amount" := Round(DataEntry."Voucher Remaining Amount" * CurrencyFactor, PosFuncProfile."Amount Rounding to");

            if (DataEntry."Voucher Remaining Amount" <= 0) and DataEntryType."Create Voucher Entry" then begin
                ErrorTxt := Text035;
                OnVoucherRemainingAmountZeroErrorText(ErrorTxt);
                exit(false);
            end;

            if DataEntry."Created by Receipt No." = Line."Receipt No." then begin
                ErrorTxt := Text036;
                exit(false);
            end;

            if DataEntry.Blocked then begin
                ErrorTxt := Text045;
                exit(false);
            end;

            OnBeforeDataEntryCheckAmount(MgrKeyActive, RLineAmount, Line, Trans, DataEntry, DataEntryType, PosFuncProfile, ErrorTxt, IsHandled, ReturnValue);
            If IsHandled then
                exit(ReturnValue);

            if (DataEntryType."Check Amount") and (not DataEntryType."Create Voucher Entry") then
                if DataEntry.Amount <> RLineAmount then begin
                    ErrorTxt := StrSubstNo(Text030, RLineAmount);
                    exit(false);
                end;
            if (DataEntryType."Expiration Policy") and
               (DataEntry."Expiring Date" <> 0D) and (DataEntry."Expiring Date" < Today) then begin
                ErrorTxt := StrSubstNo(Text043, InfoCodeRec."Data Entry Type", Input);
                exit(false);
            end;

            OneTimeRedemption := false;
            if (DataEntryType."Check Amount") and (DataEntryType."Create Voucher Entry") then begin
                if DataEntryType."Use Full Remaining Balance" then begin
                    if RLineAmount > DataEntry."Voucher Remaining Amount" then
                        RLineAmount := DataEntry."Voucher Remaining Amount";
                    if Trans."Sale Is Return Sale" then
                        Line.Amount := -RLineAmount
                    else
                        Line.Amount := RLineAmount;
                    if DataEntryType."One Time Redemption" then
                        OneTimeRedemption := true;
                end;

                OnBeforeDataEntryCheckVoucherRemainingAmt(MgrKeyActive, RLineAmount, Line, Trans, DataEntry, DataEntryType, PosFuncProfile, ErrorTxt, SkipCheck, IsHandled, ReturnValue);
                CheckVoucherRemainingAmount(RLineAmount, Line, Trans, DataEntry, DataEntryType, SkipCheck, IsHandled, ReturnValue);
                if IsHandled then
                    exit(ReturnValue);

                if not SkipCheck then begin
                    if DataEntry."Voucher Remaining Amount" - RLineAmount < 0 then begin
                        POSTransaction.PosMessage(StrSubstNo(Text034, Round(DataEntry."Voucher Remaining Amount", PosFuncProfile."Amount Rounding to")));
                        RLineAmount := DataEntry."Voucher Remaining Amount";
                        if Trans."Sale Is Return Sale" then
                            Line.Amount := -RLineAmount
                        else
                            Line.Amount := RLineAmount;
                    end;
                end;
            end;

            if (DataEntryType."Data Entry Only Allowed") and (DataEntry.Applied) and
              ((not DataEntryType."Create Voucher Entry") or (DataEntryType."Use Full Remaining Balance")) then begin
                ErrorTxt := StrSubstNo(Text031, InfoCodeRec."Data Entry Type", Input);
                exit(false);
            end;

            RLineAmountBefore := RLineAmount;
            RLineAmount := Round(RLineAmount / CurrencyFactor, PosFuncProfile."Amount Rounding to");
            DataEntry."Voucher Remaining Amount" := VoucherRemainingAmountBefore;

            if not OneTimeRedemption then begin
                DataEntry."Applied Amount" := DataEntry."Applied Amount" + RLineAmount;
                DataEntry.Applied := DataEntry."Applied Amount" = DataEntry.Amount;
            end else begin
                DataEntry."Applied Amount" := DataEntry.Amount;
                DataEntry.Applied := true;
            end;
            DataEntry."Applied by Receipt No." := Line."Receipt No.";
            DataEntry."Applied by Line No." := Line."Line No.";
            DataEntry."Date Applied" := Trans."Original Date";
            DataEntry.Modify(true);
            if DataEntryType."Create Voucher Entry" then begin
                VoucherEntries.Init;
                VoucherEntries."Voucher No." := Input;
                VoucherEntries."Voucher Type" := DataEntryType.Code;
                VoucherEntries."Store No." := Trans."Store No.";
                VoucherEntries."POS Terminal No." := Trans."POS Terminal No.";
                VoucherEntries."Transaction No." := 0;
                VoucherEntries."Line No." := Line."Line No.";
                VoucherEntries."Receipt Number" := Line."Receipt No.";
                VoucherEntries.Unposted := true;
                VoucherEntries."Entry Type" := VoucherEntries."Entry Type"::Redemption;
                VoucherEntries.Date := Trans."Original Date";
                VoucherEntries.Time := Time;
                VoucherEntries.Amount := -RLineAmount;
                VoucherEntries.Voided := false;
                if not OneTimeRedemption then
                    VoucherEntries."Remaining Amount Now" := DataEntry."Voucher Remaining Amount" - RLineAmount
                else begin
                    VoucherEntries."Remaining Amount Now" := 0;
                    VoucherEntries.Amount := -DataEntry."Voucher Remaining Amount";
                    VoucherEntries."Write Off Amount" := DataEntry."Voucher Remaining Amount" - RLineAmount;
                    VoucherEntries."One Time Redemption" := OneTimeRedemption;
                end;
                VoucherEntries."Amount In Store Currency" := -RLineAmountBefore;
                if DataEntry."Currency Code" <> '' then
                    VoucherEntries."Currency Code" := DataEntry."Currency Code"
                else
                    VoucherEntries."Currency Code" := GetCurrencyDataEntry(Trans."Store No.");
                VoucherEntries."Store Currency Code" := GetCurrencyDataEntry(Trans."Store No.");
                VoucherEntries."Currency Factor" := CurrencyFactor;
                VoucherEntries.Insert(true);
            end;

            Line.Modify;
        end;
        OnAfterTypeApplyToEntry(Input, MgrKeyActive, Training, TSError, Line, Trans, InfoCodeRec, ErrorTxt);
        exit(true);
    end;

    local procedure CheckVoucherRemainingAmount(RLineAmount: Decimal; var Line: Record "LSC POS Trans. Line"; var Trans: Record "LSC POS Transaction"; var DataEntry: Record "LSC POS Data Entry"; var DataEntryType: Record "LSC POS Data Entry Type"; var SkipCheck: Boolean; var IsHandled: Boolean; var ReturnValue: Boolean)
    var
        POSTransCU: Codeunit "LSC POS Transaction";
        POSInfocodeUtil: Codeunit "LSC POS Infocode Utility";
        CurrencyFactor: Decimal;
        RLineAmountBefore: Decimal;
        AmtOverridenLbl: Label 'Amount applied changed to %1 because the voucher is set to use full remaining balance.';
    begin
        if IsHandled or SkipCheck then
            exit;

        if not DataEntryType."Use Full Remaining Balance" then
            exit;

        if DataEntryType."One Time Redemption" then
            exit;

        if RLineAmount >= DataEntry."Voucher Remaining Amount" then
            exit;

        if (DataEntryType."Data Entry Only Allowed") and (DataEntry.Applied) and ((not DataEntryType."Create Voucher Entry") or (DataEntryType."Use Full Remaining Balance")) then
            exit;

        RLineAmount := DataEntry."Voucher Remaining Amount";
        if Trans."Sale Is Return Sale" then
            Line.Amount := -RLineAmount
        else
            Line.Amount := RLineAmount;

        CurrencyFactor := POSInfocodeUtil.GetCurrencyFactor(DataEntry."Currency Code", Trans."Store No.");

        RLineAmountBefore := RLineAmount;
        RLineAmount := Round(RLineAmount / CurrencyFactor, PosFuncProfile."Amount Rounding to");

        UpdateDataEntry(RLineAmount, Line, Trans, DataEntry);

        if DataEntryType."Create Voucher Entry" then
            CreateVoucherEntry(RLineAmount, Line, Trans, DataEntry, DataEntryType, POSInfocodeUtil, CurrencyFactor, RLineAmountBefore);

        Line.Modify;
        POSTransCU.PosMessageBanner(StrSubstNo(AmtOverridenLbl, Round(DataEntry."Voucher Remaining Amount", PosFuncProfile."Amount Rounding to")));
        IsHandled := true;
        ReturnValue := true;
    end;

    local procedure UpdateDataEntry(var RLineAmount: Decimal; var Line: Record "LSC POS Trans. Line"; var Trans: Record "LSC POS Transaction"; var DataEntry: Record "LSC POS Data Entry")
    begin
        DataEntry."Applied Amount" := DataEntry."Applied Amount" + RLineAmount;
        DataEntry.Applied := DataEntry."Applied Amount" = DataEntry.Amount;
        DataEntry."Applied by Receipt No." := Line."Receipt No.";
        DataEntry."Applied by Line No." := Line."Line No.";
        DataEntry."Date Applied" := Trans."Original Date";
        DataEntry.Modify(true);
    end;

    local procedure CreateVoucherEntry(var RLineAmount: Decimal; var Line: Record "LSC POS Trans. Line"; var Trans: Record "LSC POS Transaction"; var DataEntry: Record "LSC POS Data Entry"; var DataEntryType: Record "LSC POS Data Entry Type"; var POSInfocodeUtil: Codeunit "LSC POS Infocode Utility"; var CurrencyFactor: Decimal; var RLineAmountBefore: Decimal)
    var
        VoucherEntries: Record "LSC Voucher Entries";
    begin
        VoucherEntries.Init;
        VoucherEntries."Voucher No." := DataEntry."Entry Code";
        VoucherEntries."Voucher Type" := DataEntryType.Code;
        VoucherEntries."Store No." := Trans."Store No.";
        VoucherEntries."POS Terminal No." := Trans."POS Terminal No.";
        VoucherEntries."Transaction No." := 0;
        VoucherEntries."Line No." := Line."Line No.";
        VoucherEntries."Receipt Number" := Line."Receipt No.";
        VoucherEntries.Unposted := true;
        VoucherEntries."Entry Type" := VoucherEntries."Entry Type"::Redemption;
        VoucherEntries.Date := Trans."Original Date";
        VoucherEntries.Time := Time;
        VoucherEntries.Amount := -RLineAmount;
        VoucherEntries.Voided := false;
        VoucherEntries."Remaining Amount Now" := DataEntry."Voucher Remaining Amount" - RLineAmount;
        VoucherEntries."Amount In Store Currency" := -RLineAmountBefore;
        if DataEntry."Currency Code" <> '' then
            VoucherEntries."Currency Code" := DataEntry."Currency Code"
        else
            VoucherEntries."Currency Code" := POSInfocodeUtil.GetCurrencyDataEntry(Trans."Store No.");
        VoucherEntries."Store Currency Code" := POSInfocodeUtil.GetCurrencyDataEntry(Trans."Store No.");
        VoucherEntries."Currency Factor" := CurrencyFactor;
        VoucherEntries.Insert(true);
    end;

#pragma warning disable AS0024
    procedure GetCurrencyDataEntry(StoreNo: Code[10]): Code[10]
#pragma warning restore AS0024
    var
        Store: Record "LSC Store";
        GLSetup: Record "General Ledger Setup";
    begin
        GLSetup.Get();
        if StoreNo = '' then
            StoreNo := PosSession().StoreNo();
        if Store.Get(StoreNo) then
            if (Store."Currency Code" <> '') and (Store."Currency Code" <> GLSetup."LCY Code") then
                exit(Store."Currency Code");
        exit(GLSetup."LCY Code");
    end;

    procedure GetCurrencyFactor(DataEntryCurrencyCode: Code[10]; CurrentStoreNo: Code[10]) CurrencyFactor: Decimal
    var
        GLSetup: Record "General Ledger Setup";
        CurrencyExchangeRate: Record "Currency Exchange Rate";
        StoreCurrencyCode: Code[10];
        PreventDivideByZero: Label 'Divide by Zero Error: Currency Factor is 0';
    begin
        GLSetup.Get();
        StoreCurrencyCode := GetCurrencyDataEntry(CurrentStoreNo);
        CurrencyFactor := 1;
        if (DataEntryCurrencyCode <> StoreCurrencyCode) and (DataEntryCurrencyCode <> '') then begin
            if DataEntryCurrencyCode = GLSetup."LCY Code" then
                CurrencyFactor := CurrencyExchangeRate.ExchangeRate(Today(), StoreCurrencyCode)
            else
                if GLSetup."LCY Code" = StoreCurrencyCode then
                    CurrencyFactor := 1 / CurrencyExchangeRate.ExchangeRate(Today, DataEntryCurrencyCode)
                else
                    CurrencyFactor := CurrencyExchangeRate.ExchangeAmtFCYToFCY(Today, DataEntryCurrencyCode, StoreCurrencyCode, 1);
        end;
        if CurrencyFactor = 0 then
            Error(PreventDivideByZero);
    end;

    internal procedure IsInfocodeTriggeringOK(TableSpecificInfocode: Record "LSC Table Specific Infocode"; Requested: Enum "LSC POS Trans. Request Infoc."): Boolean
    begin
        if (TableSpecificInfocode.Triggering = TableSpecificInfocode.Triggering::"On Request") then
            if Requested = Requested::AutoOnly then
                exit(false);
        if (TableSpecificInfocode.Triggering = TableSpecificInfocode.Triggering::Automatic) then
            if Requested = Requested::RequestOnly then
                exit(false);
        exit(true);
    end;

    internal procedure IsInfoCodeUOMValid(TableSpecificInfocode: Record "LSC Table Specific Infocode"; POSTransLine: Record "LSC POS Trans. Line"): Boolean
    var
        Item: Record Item;
    begin
        if TableSpecificInfocode."Unit of Measure" = '' then
            exit(true);
        if TableSpecificInfocode."Unit of Measure" = POSTransLine."Unit of Measure" then
            exit(true);
        if POSTransLine."Unit of Measure" <> '' then
            exit(false);
        if not Item.Get(POSTransLine.Number) then
            exit(false);
        if TableSpecificInfocode."Unit of Measure" <> Item."Sales Unit of Measure" then
            exit(false);
        exit(true);
    end;

    internal procedure IsInfoCodeOncePerTransaction(var Infocode: Record "LSC Infocode"; POSTransLine: Record "LSC POS Trans. Line"): Boolean
    var
        POSTransInfocodeEntry: Record "LSC POS Trans. Infocode Entry";
        IsHandled, ReturnValue, SkipCheck : Boolean;
    begin
        If not Infocode."Once per Transaction" then
            exit(true);
        ReturnValue := true;
        POSTransInfocodeEntry.SetCurrentKey(POSTransInfocodeEntry."Receipt No.", POSTransInfocodeEntry.Infocode);
        POSTransInfocodeEntry.SetRange(POSTransInfocodeEntry."Receipt No.", POSTransLine."Receipt No.");
        POSTransInfocodeEntry.SetRange(POSTransInfocodeEntry.Infocode, Infocode.Code);

        OnBeforeFindOncePerTrans(POSTransInfocodeEntry, Infocode, POSTransLine, SkipCheck, IsHandled, ReturnValue);
        if IsHandled then
            exit(ReturnValue);
        if SkipCheck then
            exit(ReturnValue);
        if not POSTransInfocodeEntry.IsEmpty() then
            ReturnValue := false;
        exit(ReturnValue);
    end;

    internal procedure IsInfocodeRequired(var Infocode: Record "LSC Infocode"; TableSpecificInfocode: Record "LSC Table Specific Infocode"; POSTransLine: Record "LSC POS Trans. Line"): Boolean
    var
        POSTransaction: Record "LSC POS Transaction";
        ReturnValue, IsHandled : Boolean;
    begin
        OnBeforeIsInfocodeRequired(Infocode, TableSpecificInfocode, POSTransLine, ReturnValue, IsHandled);
        if IsHandled then
            exit(ReturnValue);

        if TableSpecificInfocode."Infocode Code" <> InfoCode.Code then
            exit(true);

        if not POSTransaction.Get(POSTransLine."Receipt No.") then
            exit(false);

        exit(CheckTableSpecificInfocodeWhenRequired(Infocode, TableSpecificInfocode, POSTransLine, POSTransaction));
    end;

    internal procedure CheckTableSpecificInfocodeWhenRequired(var Infocode: Record "LSC Infocode"; TableSpecificInfocode: Record "LSC Table Specific Infocode"; POSTransLine: Record "LSC POS Trans. Line"; var POSTransaction: Record "LSC POS Transaction"): Boolean
    var
        Sign: Decimal;
        ReturnValue: Boolean;
        IsHandled: Boolean;
    begin
        if POSTransaction."Sale Is Return Sale" then
            Sign := -POSTransLine.Amount
        else
            Sign := POSTransLine.Amount;

        OnBeforeCheckTableSpecificInfocodeWhenRequired(Infocode, TableSpecificInfocode, POSTransaction, POSTransLine, Sign, ReturnValue, IsHandled);
        if IsHandled then
            exit(ReturnValue);

        case TableSpecificInfocode."When Required" of
            "LSC Infocode When Required"::" ":
                ReturnValue := false;
            "LSC Infocode When Required"::Negative:
                ReturnValue := Sign < 0;
            "LSC Infocode When Required"::Positive:
                ReturnValue := Sign >= 0;
            //Transaction Returns don't run this code - valid infocodes are put into the Return Buffer
            "LSC Infocode When Required"::Always, "LSC Infocode When Required"::"Exclude Transaction Return", "LSC Infocode When Required"::"On Excluding Ingredient":
                ReturnValue := true;
            else
                ReturnValue := false;
        end;
        exit(ReturnValue);
    end;

    internal procedure InfocodePassesRandomRequirements(var Infocode: Record "LSC Infocode"; POSTransLine: Record "LSC POS Trans. Line"): Boolean
    var
        IsHandled: Boolean;
        ReturnValue: Boolean;
    begin
        ReturnValue := true;
        OnBeforeRandomFactor(Infocode, POSTransLine, IsHandled, ReturnValue);
        if IsHandled then
            exit(ReturnValue);

        if Infocode."Random Factor %" = 100 then
            exit(true);
        exit(Infocode.RandomTrue());
    end;

    internal procedure UpdateQuantityHandling(var Infocode: Record "LSC Infocode"; TableSpecificInfocode: Record "LSC Table Specific Infocode")
    begin
        if TableSpecificInfocode."Quantity Handling" <> TableSpecificInfocode."Quantity Handling"::"From Infocode" then
            Infocode."Quantity Handling" := TableSpecificInfocode."Quantity Handling" - 1;
        if TableSpecificInfocode."Specific Parent Qty. Handling" then
            Infocode."Parent Qty. Handling" := TableSpecificInfocode."Parent Qty. Handling";
    end;

    procedure TypeCreateDataEntryEx(var Input: Text; MgrKeyActive: Boolean; Training: Boolean; var TSError: Boolean; var Line: Record "LSC Pos Trans. Line"; var Trans: Record "LSC POS Transaction"; var InfoCodeRec: Record "LSC Infocode"; var ErrorTxt: Text): Boolean
    begin
        exit(TypeCreateDataEntry(Input, MgrKeyActive, Training, TSError, Line, Trans, InfoCodeRec, ErrorTxt));
    end;

    internal procedure OnVoidingLine_VoidRelatedInfocodeEntries(POSTransLine: Record "LSC POS Trans. Line")
    var
        POSTransInfoEntry: Record "LSC POS Trans. Infocode Entry";
    begin
        POSTransInfoEntry.Reset;
        POSTransInfoEntry.SetRange("Receipt No.", POSTransLine."Receipt No.");
        POSTransInfoEntry.SetRange("Line No.", POSTransLine."Line No.");
        if not POSTransInfoEntry.IsEmpty() then
            POSTransInfoEntry.ModifyAll(Status, POSTransInfoEntry.Status::Voided);
        POSTransInfoEntry.Reset();

        if (POSTransLine."Entry Type" in [POSTransLine."Entry Type"::Item, POSTransLine."Entry Type"::FreeText]) and  //Void the infocode that triggered the line
           (POSTransLine."Parent Line" > 0) and
           (POSTransLine."Parent Line" <> POSTransLine."Line No.")
        then begin
            if POSTransInfoEntry.Get(
                 POSTransLine."Receipt No.", POSTransInfoEntry."Transaction Type"::"Sales Entry", POSTransLine."Parent Line",
                 POSTransLine."Orig. from Infocode", POSTransLine."Infocode Entry Line No.")
            then begin
                if POSTransInfoEntry.Status <> POSTransInfoEntry.Status::Voided then begin
                    if POSTransInfoEntry."Selected Quantity" > POSTransLine."Infocode Selected Qty." then
                        POSTransInfoEntry."Selected Quantity" := POSTransInfoEntry."Selected Quantity" - POSTransLine."Infocode Selected Qty."
                    else
                        POSTransInfoEntry.Status := POSTransInfoEntry.Status::Voided;
                    POSTransInfoEntry.Modify();
                end;
            end;
        end;
    end;

    internal procedure OnChangeQuantity_ShowPopupForSelectingModifiers(LinkedPOSTransLine: Record "LSC POS Trans. Line"): Boolean
    var
        POSTransInfoEntry: Record "LSC POS Trans. Infocode Entry";
    begin
        POSTransInfoEntry.LoadFields("Infocode Parent Qty. Handling");
        if POSTransInfoEntry.Get(
            LinkedPOSTransLine."Receipt No.", POSTransInfoEntry."Transaction Type"::"Sales Entry", LinkedPOSTransLine."Parent Line",
            LinkedPOSTransLine."Orig. from Infocode", LinkedPOSTransLine."Infocode Entry Line No.")
        then
            if POSTransInfoEntry."Infocode Parent Qty. Handling" = POSTransInfoEntry."Infocode Parent Qty. Handling"::SelectOptionsFor then
                exit(true);
        exit(false);
    end;

    internal procedure OnChangeQuantity_UpdateInfocodeEntries(POSTransLine: Record "LSC POS Trans. Line")
    var
        POSTransInfoEntry: Record "LSC POS Trans. Infocode Entry";
    begin
        if POSTransLine."Entry Type" <> "LSC POS Trans. Line Entry Type"::Item then
            exit;
        POSTransInfoEntry.SetRange("Receipt No.", POSTransLine."Receipt No.");
        POSTransInfoEntry.SetRange("Transaction Type", POSTransInfoEntry."Transaction Type"::"Sales Entry");
        POSTransInfoEntry.SetRange("Line No.", POSTransLine."Line No.");
        if POSTransInfoEntry.IsEmpty() then
            exit;
        POSTransInfoEntry.ModifyAll(Amount, POSTransLine.Amount);
    end;

    internal procedure OnSplitLine_InsertInfocodeEntriesForNewLine(var BasePOSTransLine: Record "LSC POS Trans. Line"; var NewPOSTransLine: Record "LSC POS Trans. Line")
    var
        POSTransInfoEntry: Record "LSC POS Trans. Infocode Entry";
        NewPOSTransInfoEntry: Record "LSC POS Trans. Infocode Entry";
    begin
        POSTransInfoEntry.SetRange("Receipt No.", BasePOSTransLine."Receipt No.");
        POSTransInfoEntry.SetRange("Transaction Type", POSTransInfoEntry."Transaction Type"::"Sales Entry");
        POSTransInfoEntry.SetRange("Line No.", BasePOSTransLine."Line No.");
        if not POSTransInfoEntry.FindSet() then
            exit;
        repeat
            NewPOSTransInfoEntry.TransferFields(POSTransInfoEntry, true);
            NewPOSTransInfoEntry."Line No." := NewPOSTransLine."Line No.";
            NewPOSTransInfoEntry.Amount := NewPOSTransLine.Amount;
            NewPOSTransInfoEntry.Date := Today;
            NewPOSTransInfoEntry.Time := Time;
            NewPOSTransInfoEntry.Insert(true);
        until POSTransInfoEntry.Next() = 0;
    end;

    procedure ChangeUOMPressed_ReplaceLinkedLinesWithNewUOM(ParentPOSTransLine: Record "LSC POS Trans. Line")
    var
        LinkedPOSTransLine: Record "LSC POS Trans. Line";
        InfocodeRec: Record "LSC Infocode";
        POSControlInterface: Codeunit "LSC POS Control Interface";
        InfocodeList: List of [Code[20]];
        InfocodeCode: Code[20];
    begin
        LinkedPOSTransLine.SetLoadFields("Orig. from Infocode");
        LinkedPOSTransLine.SetCurrentKey("Receipt No.", "Parent Line");
        LinkedPOSTransLine.SetRange("Receipt No.", ParentPOSTransLine."Receipt No.");
        LinkedPOSTransLine.SetRange("Parent Line", ParentPOSTransLine."Line No.");
        LinkedPOSTransLine.SetRange("Entry Status", LinkedPOSTransLine."Entry Status"::" ");
        LinkedPOSTransLine.SetFilter("Line No.", '<>%1', ParentPOSTransLine."Line No.");
        LinkedPOSTransLine.SetFilter("Orig. from Infocode", '<>%1', '');
        if not LinkedPOSTransLine.Find('-') then
            exit;
        repeat
            InfocodeRec.SetLoadFields("Filter by Parent UOM");
            if InfocodeRec.Get(LinkedPOSTransLine."Orig. from Infocode") then
                if InfocodeRec."Filter by Parent UOM" = InfocodeRec."Filter by Parent UOM"::Yes then
                    if not InfocodeList.Contains(InfocodeRec.Code) then
                        InfoCodeList.Add(InfocodeRec.Code);
        until LinkedPOSTransLine.Next() = 0;
        if InfocodeList.Count = 0 then
            exit;
        foreach InfocodeCode in InfocodeList do
            POSControlInterface.PostCommand("LSC POS Command"::POPUPINFO_REPL_UOM, InfocodeCode);
    end;

    internal procedure ApplyInfocodeOnVoiding(POSTransLine: Record "LSC POS Trans. Line"; VoidingInfocode: Code[20]; VoidingSubcode: Code[20])
    var
        PosTrInfoEntry: Record "LSC POS Trans. Infocode Entry";
        POSSession: Codeunit "LSC POS Session";
    begin
        PosTrInfoEntry.Init;
        PosTrInfoEntry."Receipt No." := POSTransLine."Receipt No.";
        PosTrInfoEntry."Line No." := POSTransLine."Line No.";
        PosTrInfoEntry."Transaction Type" := PosTrInfoEntry."Transaction Type"::"Sales Entry";
        PosTrInfoEntry.Infocode := VoidingInfocode;
        PosTrInfoEntry.Information := VoidingSubcode;
        PosTrInfoEntry."Store No." := POSTransLine."Store No.";
        PosTrInfoEntry.Date := Today;
        PosTrInfoEntry.Time := Time;
        PosTrInfoEntry."POS Terminal No." := POSSession.TerminalNo();
        PosTrInfoEntry."Staff ID" := POSSESSION.StaffID;
        PosTrInfoEntry."Type of Input" := PosTrInfoEntry."Type of Input"::SubCode;
        PosTrInfoEntry.Subcode := VoidingSubcode;
        PosTrInfoEntry."Selected Quantity" := POSTransLine."Infocode Selected Qty.";
        PosTrInfoEntry.Counter := 1;
        PosTrInfoEntry.Status := PosTrInfoEntry.Status::Voided;
        PosTrInfoEntry."Source Code" := POSTransLine."Orig. from Infocode";
        PosTrInfoEntry.Information := POSTransLine."Orig. from Subcode";
        PosTrInfoEntry.Insert(true);
    end;

    internal procedure InfocodeIsAssignedToItem(InfocodeIn: Record "LSC Infocode"; Item: Record Item; var ErrorText: Text): Boolean
    var
        TableSpecificInfocode: Record "LSC Table Specific Infocode";
        ItemNotLinkedToInfocodeErr: Label 'Item %1 is not linked to %2 %3.';
    begin
        TableSpecificInfocode.SetRange("Table ID", Database::Item);
        TableSpecificInfocode.SetRange(Value, Item."No.");
        TableSpecificInfocode.SetRange("Infocode Code", InfocodeIn.Code);
        if not TableSpecificInfocode.IsEmpty() then
            exit(true);

        TableSpecificInfocode.SetRange("Table ID", Database::"LSC Retail Product Group");
        TableSpecificInfocode.SetRange(Value, Item."LSC Retail Product Code");
        if not TableSpecificInfocode.IsEmpty() then
            exit(true);

        TableSpecificInfocode.SetRange("Table ID", Database::"Item Category");
        TableSpecificInfocode.SetRange(Value, Item."Item Category Code");
        if not TableSpecificInfocode.IsEmpty() then
            exit(true);

        ErrorText := StrSubstNo(ItemNotLinkedToInfocodeErr, Item.Description, InfocodeIn.TableCaption, InfocodeIn.Code);
        exit(false);
    end;

    internal procedure POSTransInfoEntry_Initialize(
        POSTransLine: Record "LSC POS Trans. Line";
        var POSTransInfoEntry: Record "LSC POS Trans. Infocode Entry";
        InfocodeRec: Record "LSC Infocode";
        SubCodeRec: Record "LSC Information Subcode";
        Input: Text;
        Quantity: Decimal;
        SerialNo: Text;
        EntryVariantCode: Code[20];
        SetPrice: Boolean;
        NewPrice: Decimal;
        LinkedLineInserted: Boolean)
    var
        POSTransaction: Record "LSC POS Transaction";
    begin
        POSTransInfoEntry.Init;
        POSTransInfoEntry."Receipt No." := POSTransLine."Receipt No.";
        POSTransInfoEntry."Transaction Type" := POSTransInfoEntry."Transaction Type"::Header;
        POSTransInfoEntry.Infocode := InfoCodeRec.Code;
        POSTransInfoEntry."Store No." := PosSession().StoreNo;
        POSTransInfoEntry.Information := Input;
        POSTransInfoEntry.Date := Today;
        POSTransInfoEntry.Time := Time;
        POSTransInfoEntry."POS Terminal No." := PosSession().TerminalNo;
        POSTransInfoEntry."Staff ID" := PosSession().StaffID;
        POSTransInfoEntry."Type of Input" := "LSC Input Type".FromInteger(InfoCodeRec.Type.AsInteger());
        POSTransInfoEntry.Subcode := SubCodeRec.Subcode;
        POSTransInfoEntry."Selected Quantity" := Quantity;
        POSTransInfoEntry."Serial No." := SerialNo;
        POSTransInfoEntry."Entry Variant Code" := EntryVariantCode;
        POSTransInfoEntry."Entry Trigger Function" := SubCodeRec."Trigger Function";
        POSTransInfoEntry."Entry Trigger Code" := SubCodeRec."Trigger Code";
        POSTransInfoEntry."Entry Unit of Measure" := SubCodeRec."Unit of Measure";
        POSTransInfoEntry."Set Price" := SetPrice;
        POSTransInfoEntry."New Price" := NewPrice;
        POSTransInfoEntry."Skip Posting to Info. Entry" := false;
        POSTransInfoEntry."Line Inserted and Linked" := LinkedLineInserted;
        if LinkedLineInserted then
            POSTransInfoEntry.Status := POSTransInfoEntry.Status::Processed;

        if InfoCodeRec.Type = InfoCodeRec.Type::"Numeric Input" then begin
            if InfoCodeRec."Value is Amt./Qty." then
                if not Evaluate(POSTransInfoEntry."Info. Amt.", Input) then
                    POSTransInfoEntry."Info. Amt." := 0;
        end else
            if InfoCodeRec."Value is Amt./Qty." and (POSTransLine."Line No." = 0) then
                if POSTransaction.Get(POSTransLine."Receipt No.") then begin
                    POSTransaction.CalcFields("Gross Amount");
                    POSTransInfoEntry."Info. Amt." := POSTransaction."Gross Amount";
                    POSTransInfoEntry.Amount := POSTransaction."Gross Amount";
                end;
        if InfoCodeRec."Std 1. in Value" and (POSTransInfoEntry."Info. Amt." = 0) then
            POSTransInfoEntry."Info. Amt." := 1;

        if POSTransLine."Line No." = 0 then
            exit;

        if (POSActions."Action Trigger" = "LSC Action Trigger"::"Discount at Total") then begin
            POSTransInfoEntry."Transaction Type" := POSTransInfoEntry."Transaction Type"::Header;
        end else begin
            case POSTransLine."Entry Type" of
                POSTransLine."Entry Type"::Item:
                    POSTransInfoEntry."Transaction Type" := POSTransInfoEntry."Transaction Type"::"Sales Entry";
                POSTransLine."Entry Type"::Payment:
                    POSTransInfoEntry."Transaction Type" := POSTransInfoEntry."Transaction Type"::"Payment Entry";
                POSTransLine."Entry Type"::IncomeExpense:
                    POSTransInfoEntry."Transaction Type" := POSTransInfoEntry."Transaction Type"::"Income/Expense Entry";
                POSTransLine."Entry Type"::PerDiscount:
                    POSTransInfoEntry."Transaction Type" := POSTransInfoEntry."Transaction Type"::"Periodic Discount Info";
            end;
        end;
        POSTransInfoEntry."Infocode Parent Qty. Handling" := InfoCodeRec."Parent Qty. Handling";
    end;

    internal procedure InfocodeWithMultipleSelection(InfocodeIn: Record "LSC Infocode"): Boolean
    var
        RetailSetup: Record "LSC Retail Setup";
    begin
        if RetailSetup.Popup_NewFunctionality() then
            exit((InfocodeIn."Multiple Selection") or (InfocodeIn."Parent Qty. Handling" = InfocodeIn."Parent Qty. Handling"::SelectOptionsFor));

        exit(InfocodeIn."Multiple Selection" or (InfocodeIn."Quantity Handling" = InfocodeIn."Quantity Handling"::"Select Items up to Qty."));
    end;

    internal procedure QtyHandling_UpdateParentQtyHandling()
    var
        Infocode: Record "LSC Infocode";
        TableSpecificInfocode: Record "LSC Table Specific Infocode";
    begin
        InfoCode.SetRange("Link Item Lines to Trigg. Line", false);
        if not Infocode.IsEmpty() then
            Infocode.ModifyAll("Parent Qty. Handling", Infocode."Parent Qty. Handling"::None, true);

        Infocode.SetRange("Link Item Lines to Trigg. Line", true);
        Infocode.SetRange("Quantity Handling", Infocode."Quantity Handling"::"Multiply Items w/Qty.");
        if not Infocode.IsEmpty() then
            Infocode.ModifyAll("Parent Qty. Handling", Infocode."Parent Qty. Handling"::MultiplyOptions, true);

        Infocode.SetRange("Quantity Handling", Infocode."Quantity Handling"::"Select Items up to Qty.");
        if not Infocode.IsEmpty() then
            Infocode.ModifyAll("Parent Qty. Handling", Infocode."Parent Qty. Handling"::SelectOptionsFor, true);

        Infocode.SetRange("Quantity Handling", Infocode."Quantity Handling"::"Split-Select Items for Qty. 1");
        if not Infocode.IsEmpty() then
            Infocode.ModifyAll("Parent Qty. Handling", Infocode."Parent Qty. Handling"::MultiplyOptions, true);

        TableSpecificInfocode.SetRange("Quantity Handling", TableSpecificInfocode."Quantity Handling"::"Multiply Items w/Qty.");
        if not TableSpecificInfocode.IsEmpty() then begin
            TableSpecificInfocode.ModifyAll("Parent Qty. Handling", TableSpecificInfocode."Parent Qty. Handling"::MultiplyOptions, true);
            TableSpecificInfocode.ModifyAll("Specific Parent Qty. Handling", true);
        end;

        TableSpecificInfocode.SetRange("Quantity Handling", TableSpecificInfocode."Quantity Handling"::"Select Items up to Qty.");
        if not TableSpecificInfocode.IsEmpty() then begin
            TableSpecificInfocode.ModifyAll("Parent Qty. Handling", TableSpecificInfocode."Parent Qty. Handling"::SelectOptionsFor, true);
            TableSpecificInfocode.ModifyAll("Specific Parent Qty. Handling", true);
        end;

        TableSpecificInfocode.SetRange("Quantity Handling", TableSpecificInfocode."Quantity Handling"::"Split-Select Items for Qty. 1");
        if not TableSpecificInfocode.IsEmpty() then begin
            TableSpecificInfocode.ModifyAll("Parent Qty. Handling", TableSpecificInfocode."Parent Qty. Handling"::MultiplyOptions, true);
            TableSpecificInfocode.ModifyAll("Specific Parent Qty. Handling", true);
        end;

        TableSpecificInfocode.SetRange("Quantity Handling", TableSpecificInfocode."Quantity Handling"::"From Infocode");
        if not TableSpecificInfocode.IsEmpty() then begin
            TableSpecificInfocode.ModifyAll("Parent Qty. Handling", TableSpecificInfocode."Parent Qty. Handling"::FromInfocode, true);
            TableSpecificInfocode.ModifyAll("Specific Parent Qty. Handling", false);
        end;
    end;

    internal procedure GetConfirmationQstOnCancelingInfocode(): Text
    var
        POSSession: Codeunit "LSC POS Session";
        CancelText: Text;
        InfocodeRequiredCancelQst: Label 'InfoCode Input is required\Do you want to cancel the line?';
    begin
        CancelText := POSSession.GetValue('INFOCODE_CANCEL_QST');
        if CancelText = '' then
            CancelText := InfocodeRequiredCancelQst
        else
            POSSession.DeleteValue('INFOCODE_CANCEL_QST');
        exit(CancelText);
    end;

    internal procedure SetConfirmationQstOnCancelingInfocode(CancelText: Text)
    var
        POSSession: Codeunit "LSC POS Session";
    begin
        POSSession.SetValue('INFOCODE_CANCEL_QST', CancelText);
    end;

    internal procedure ItemOnLineHasInfocodesAssigned(POSTransaction: Record "LSC POS Transaction"; var LineRec: Record "LSC POS Trans. Line"; Requested: Enum "LSC POS Trans. Request Infoc."; Parameter: Text; var ErrorText: Text): Boolean
    var
        HospServiceLocator: Codeunit "LSC Hosp. Service Locator";
        ServiceLocator: Codeunit "LSC Service Locator";
        LineRecFound: Boolean;
        OriginalLineInfocode: Code[20];
        NoRequestInfocodeForVoidedMsg: Label 'You cannot request infocodes for a voided line.';
        OnlyRequestInfocodeForItemsMsg: Label 'You can only request infocodes for items.';
        ItemHasNoInfoCodeMsg: Label 'The selected item does not have any infocodes.';
        LineIsNotLinkedMsg: Label 'The selected line is not linked to another line. You cannot use Parameter %1.';
    begin
        if (LineRec."Entry Status" = LineRec."Entry Status"::Voided) then begin
            ErrorText := NoRequestInfocodeForVoidedMsg;
            exit(false);
        end;

        OriginalLineInfocode := LineRec."Orig. from Infocode";

        case Parameter of
            'CHANGELINESEL':
                begin
                    if not FindParentLine(LineRec) then begin
                        ErrorText := StrSubstNo(LineIsNotLinkedMsg, Parameter);
                        exit(false);
                    end;
                    ServiceLocator.PosSession().SetValue("LSC POS Tag"::PopupChgLineInfocode, OriginalLineInfocode);
                    LineRecFound := true;
                end;
            'LINKEDLINE':
                LineRecFound := true;
        end;

        if (LineRec."Entry Type" <> LineRec."Entry Type"::Item) or (LineRec.Number = '') then begin
            if Requested <> "LSC POS Trans. Request Infoc."::QtyHandlingSelectForOnly then
                ErrorText := OnlyRequestInfocodeForItemsMsg;
            exit(false);
        end;

        if Requested <> Requested::QtyHandlingSelectForOnly then
            if not HospServiceLocator.HospitalityFunctions().KDSCheckOnAddingModifierOK(POSTransaction, LineRec) then
                exit(false);

        ErrorText := ItemHasNoInfoCodeMsg;

        if LineRecFound then
            exit(InfoCodeRequired('ITEM', LineRec.Number, ''));

        if InfoCodeRequired('ITEM', LineRec.Number, '') then
            exit(true);

        if not FindParentLine(LineRec) then
            exit(false);

        exit(InfoCodeRequired('ITEM', LineRec.Number, ''));
    end;

    local procedure FindParentLine(var LineRec: Record "LSC POS Trans. Line"): Boolean
    begin
        if LineRec."Parent Line" = 0 then
            exit(false);
        if LineRec."Parent Line" = LineRec."Line No." then
            exit(false);
        exit(LineRec.Get(LineRec."Receipt No.", LineRec."Parent Line"));
    end;

    #region Getters and Setters

    procedure SetPosFuncProfile(FunctionalityProfile: Record "LSC POS Func. Profile")
    begin
        PosFuncProfile := FunctionalityProfile;
    end;

    procedure GetPosFuncProfile(): Record "LSC POS Func. Profile"
    begin
        exit(PosFuncProfile);
    end;

    procedure SetInfoCode(InfoCode: Record "LSC Infocode")
    begin
        gInfoCode := InfoCode;
    end;

    procedure GetInfoCode(): Record "LSC Infocode"
    begin
        exit(gInfoCode);
    end;

    procedure SetTabSpecInfo(TabSpecInfo: Record "LSC Table Specific Infocode")
    begin
        gTabSpecInfo := TabSpecInfo;
    end;

    procedure GetTabSpecInfo(): Record "LSC Table Specific Infocode"
    begin
        exit(gTabSpecInfo);
    end;

    procedure SetRefundInfoCodeBuffer(RefundBuffer: Record "LSC Refund Infocode Buffer" temporary)
    begin
        RefundInfoCodeBuffer := RefundBuffer;
    end;

    procedure GetRefundInfoCodeBuffer(): Record "LSC Refund Infocode Buffer" temporary
    begin
        exit(RefundInfoCodeBuffer);
    end;

    procedure SetPosActions(POSActionsRec: Record "LSC POS Actions")
    begin
        POSActions := POSActionsRec;
    end;

    procedure GetPosActions(): Record "LSC POS Actions"
    begin
        exit(POSActions);
    end;

    procedure SetPOSActionInfocode(POSActionInfocode: Code[20])
    begin
        POSActionInfocode := POSActionInfocode;
    end;

    procedure GetPOSActionInfocode(): Code[20]
    begin
        exit(POSActionInfocode);
    end;

    procedure SetShiftLineOffset(LineOffset: Integer)
    begin
        ShiftLineOffset := LineOffset;
    end;

    procedure GetShiftLineOffset(): Integer
    begin
        exit(ShiftLineOffset);
    end;

    #endregion

    procedure AsCodeunit(): Codeunit "LSC POS Infocode Utility"
    begin
        exit(this);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeTypeApplyToEntryV2(var Input: Text; MgrKeyActive: Boolean; Training: Boolean; var TSError: Boolean; var Line: Record "LSC Pos Trans. Line"; var Trans: Record "LSC POS Transaction"; var InfoCodeRec: Record "LSC Infocode"; var ErrorTxt: Text; var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterTypeApplyToEntry(Input: Text; MgrKeyActive: Boolean; Training: Boolean; var TSError: Boolean; var Line: Record "LSC Pos Trans. Line"; var Trans: Record "LSC POS Transaction"; var InfoCodeRec: Record "LSC Infocode"; var ErrorTxt: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeTypeCreateDataEntryV2(var Input: Text; var NewInput: Text; MgrKeyActive: Boolean; Training: Boolean; RLineAmount: Decimal; NextCode: Code[20]; NumSer: Code[10]; var TSError: Boolean; var VoucherRemainingAmount: Decimal; var VoucherEntries: Record "LSC Voucher Entries"; var Line: Record "LSC Pos Trans. Line"; var Trans: Record "LSC POS Transaction"; var BarcodeMasksRec: Record "LSC Barcode Mask"; var DataEntry: Record "LSC POS Data Entry"; var DataEntryType: Record "LSC POS Data Entry Type"; var InfoCodeRec: Record "LSC Infocode"; var ErrorTxt: Text; var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterTypeCreateDataEntry(Input: Text; var NewInput: Text; MgrKeyActive: Boolean; Training: Boolean; RLineAmount: Decimal; NextCode: Code[20]; NumSer: Code[10]; var TSError: Boolean; var VoucherRemainingAmount: Decimal; var VoucherEntries: Record "LSC Voucher Entries"; var Line: Record "LSC Pos Trans. Line"; var Trans: Record "LSC POS Transaction"; var BarcodeMasksRec: Record "LSC Barcode Mask"; var DataEntry: Record "LSC POS Data Entry"; var DataEntryType: Record "LSC POS Data Entry Type"; var InfoCodeRec: Record "LSC Infocode"; var ErrorTxt: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeTypeStaffInput(Input: Text; Staff: Record "LSC Staff"; var ErrorTxt: Text; var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterTypeStaffInput(Input: Text; Staff: Record "LSC Staff"; var ErrorTxt: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeTypeCustomerInput(Input: Text; Customer: Record Customer; var ErrorTxt: Text; var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterTypeCustomerInput(Input: Text; Customer: Record Customer; var ErrorTxt: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeTypeItemInput(Input: Text; var Item: Record Item; var ErrorTxt: Text; var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterTypeItemInput(Input: Text; var Item: Record Item; var ErrorTxt: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeTypeNumericInput(Input: Text; Dec: Decimal; var InfoCodeRec: Record "LSC Infocode"; var ErrorTxt: Text; var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterTypeNumericInput(vInput: Text; Dec: Decimal; var InfoCodeRec: Record "LSC Infocode"; var ErrorTxt: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeTypeSelection(Input: Text; var SubCodeRec: Record "LSC Information Subcode"; var InfoCodeRec: Record "LSC Infocode"; var ErrorTxt: Text; var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterTypeSelection(Input: Text; var SubCodeRec: Record "LSC Information Subcode"; var InfoCodeRec: Record "LSC Infocode"; var ErrorTxt: Text; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeIsInputOkV3(var InfoCodeRec: Record "LSC Infocode"; Input: Text; var ErrorTxt: Text; var Line: Record "LSC POS Trans. Line"; var Canceled: Boolean; MgrKeyActive: Boolean; Training: Boolean; var TSError: Boolean; Quantity: Decimal; SerialNo: Code[50]; EntryVariantCode: Code[10]; SetPrice: Boolean; NewPrice: Decimal; LinkedLineInserted: Boolean; var EntryLineNo: Integer; var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInfocodeRequired(Module: Code[10]; "Code": Code[20]; Code2: Code[20]; var Handled: Boolean; var ReturnValue: Boolean; var TabSpecInfo: Record "LSC Table Specific Infocode")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterViewDataEntryBalance(DataEntryType: Code[20]; DataEntryNo: Code[20]; var Balance: Decimal; var ExpirationDate: Date; var ErrorTxt: Text[250])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeViewDataEntryBalance(DataEntryType: Code[20]; DataEntryNo: Code[20]; var TsError: Integer; var Balance: Decimal; var ExpirationDate: Date; var ErrorTxt: Text; var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertInfoEntry(var InfoCodeEntry: Record "LSC POS Trans. Infocode Entry"; var PosTransLine: Record "LSC POS Trans. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeDataEntryCheckAmount(MgrKeyActive: Boolean; RLineAmount: Decimal; var Line: Record "LSC POS Trans. Line"; var Trans: Record "LSC POS Transaction";
    var DataEntry: Record "LSC POS Data Entry"; var DataEntryType: Record "LSC POS Data Entry Type"; PosFuncProfile: Record "LSC POS Func. Profile"; var ErrorTxt: Text; var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeDataEntryCheckVoucherRemainingAmt(MgrKeyActive: Boolean; RLineAmount: Decimal; var Line: Record "LSC POS Trans. Line"; var Trans: Record "LSC POS Transaction"; var DataEntry: Record "LSC POS Data Entry";
    var DataEntryType: Record "LSC POS Data Entry Type"; PosFuncProfile: Record "LSC POS Func. Profile"; var ErrorText: Text; var SkipCheck: Boolean; var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeRandomFactor(InfoCodeEntry: Record "LSC Infocode"; var PosTransLine: Record "LSC POS Trans. Line"; var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindOncePerTrans(var InfoEntry: Record "LSC POS Trans. Infocode Entry"; InfoCodeEntry: Record "LSC Infocode"; var PosTransLine: Record "LSC POS Trans. Line"; var SkipCheck: Boolean; var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeVoucherEntriesInsert(var VoucherEntries: Record "LSC Voucher Entries")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckBarcodeMaskTypeCreateDataEntry(InfoCodeRec: Record "LSC Infocode"; DataEntryType: Record "LSC POS Data Entry Type"; var Input: Text; var BarcodeMaskRec: Record "LSC Barcode Mask"; var ErrorTxt: Text; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnFindModule(Module: Code[10]; var TabSpecInfo: Record "LSC Table Specific Infocode"; PosFuncProfile: Record "LSC POS Func. Profile"; POSActions: Record "LSC POS Actions"; POSActionInfocode: Code[20]; var RetValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterDataEntryNewInputGenerated(var Input: Text; InfocodeRec: Record "LSC Infocode"; DataEntryType: Record "LSC POS Data Entry Type"; DataEntry: Record "LSC POS Data Entry"; BarcodeMaskRec: Record "LSC Barcode Mask"; var Trans: Record "LSC POS Transaction"; line: Record "LSC POS Trans. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckTableSpecificInfocodeWhenRequired(var InfoCodeRec: Record "LSC Infocode"; var TabSpecInfo: Record "LSC Table Specific Infocode"; var POSTransaction: Record "LSC POS Transaction"; POSTransLine: Record "LSC POS Trans. Line"; Sign: Decimal; var ReturnValue: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeIsInfocodeRequired(var InfoCodeRec: Record "LSC Infocode"; var TabSpecInfo: Record "LSC Table Specific Infocode"; POSTransLine: Record "LSC POS Trans. Line"; var ReturnValue: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterTSDataEntries_TypeCreateDataEntry(Input: Text; InfoCodeRec: Record "LSC Infocode"; DataEntryType: Record "LSC POS Data Entry Type"; DataEntry: Record "LSC POS Data Entry"; POSTransaction: Record "LSC POS Transaction"; POSTransLine: Record "LSC POS Trans. Line"; var RLineAmount: Decimal; var ErrorTxt: Text; var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckZeroInBarcode(POSDataEntryType: Record "LSC POS Data Entry Type"; BarcodeMask: Record "LSC Barcode Mask"; NewInput: Text[30]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnVoucherRemainingAmountZeroErrorText(var ErrorTxt: Text)
    begin
    end;

    #region Service Locator Accessors

    local procedure POSTransactionServiceUtility(): Interface "LSC IPOSTransactionServerUtility"
    begin
        exit(ServiceLocator.POSTransactionServiceUtility());
    end;

    local procedure PosSession(): Interface "LSC IPosSession"
    begin
        exit(ServiceLocator.PosSession());
    end;

    local procedure TrainingService(): Interface "LSC ITrainingService"
    begin
        exit(ServiceLocator.TrainingService());
    end;
    #endregion
}