codeunit 99001570 "LSC POS Transaction"
{
    SingleInstance = true;
    TableNo = "LSC POS Menu Line";

    var
        POSTransLine: Record "LSC POS Trans. Line";
        POSTRANS: Codeunit "LSC POS Transaction Impl";
        ServiceLocator: Codeunit "LSC Service Locator";

    trigger OnRun()
    begin
        POSTRANS.Run(Rec);
    end;

    procedure ValidateInput()
    begin
        POSTRANS.ValidateInput();
    end;

    procedure ValidateRecordIDInput(pRecordID: RecordID; pConfirmSelection: Boolean): Boolean
    begin
        exit(POSTRANS.ValidateRecordIDInput(pRecordID, pConfirmSelection));
    end;

    procedure RunCommand(var MenuLine: Record "LSC POS Menu Line"): Boolean
    begin
        exit(POSTRANS.RunCommand(MenuLine));
    end;

    procedure SetFunctionMode(FunctionCode: Code[20])
    begin
        POSTRANS.SetFunctionMode(FunctionCode);
    end;

    procedure GetInputPrompt(): Text[30]
    begin
        exit(POSTRANS.GetInputPrompt());
    end;

    procedure InsertPaymentLine()
    begin
        POSTRANS.InsertPaymentLine();
    end;

    procedure TransactionTendered()
    begin
        POSTRANS.TransactionTendered();
    end;

    procedure TenderKeyPressed(TenderTypeCode: Code[10])
    begin
        POSTRANS.TenderKeyPressed(TenderTypeCode);
    end;

    procedure TenderKeyPressedEx(TenderTypeCode: Code[10]; TenderAmountText: Text)
    begin
        POSTRANS.TenderKeyPressedEx(TenderTypeCode, TenderAmountText);
    end;

    [Obsolete('Legacy Card functionality is being removed. Replacement information will be given in online help', '29.0')]
#pragma warning disable AL0432
    procedure AskForCard()
    begin
        POSTRANS.AskForCard();
    end;
#pragma warning restore AL0432

    procedure InsertCardPaymentLine(pCardEntryNo: Integer)
    begin
        POSTRANS.InsertCardPaymentLine(pCardEntryNo);
    end;

    procedure SetCustomer(pCustomerNo: Code[20])
    begin
        POSTRANS.SetCustomer(pCustomerNo);
    end;

    procedure DiscAmPressedEx(DecPr: Decimal)
    begin
        POSTRANS.DiscAmPressedEx(DecPr);
    end;

    procedure ChangePricePressed(Value: Text[30])
    begin
        POSTRANS.ChangePricePressed(Value);
    end;

    procedure CalcTotals()
    begin
        POSTRANS.CalcTotals();
    end;

    procedure TotalPressed(pSkipTenderDiscAtTotal: Boolean): Boolean
    begin
        exit(POSTRANS.TotalPressed(pSkipTenderDiscAtTotal));
    end;

    procedure PostPressed()
    begin
        POSTRANS.PostPressed();
    end;

    procedure SalePressed(Keyed: Boolean)
    begin
        POSTRANS.SalePressed(Keyed);
    end;

    procedure SalePressed(Keyed: Boolean; FromInit: Boolean)
    begin
        POSTRANS.SalePressed(Keyed, FromInit);
    end;

    procedure RefundPressed(Keyed: Boolean)
    begin
        POSTRANS.RefundPressed(Keyed);
    end;

    procedure PostTransaction(PrintTransaction: Boolean)
    begin
        POSTRANS.PostTransaction(PrintTransaction);
    end;

    procedure GetLastCardEntryReceiptNo(): Code[20]
    begin
        exit(POSTRANS.GetLastCardEntryReceiptNo());
    end;

    procedure PrintZReport(DoChecks: Boolean; AskUser: Boolean)
    begin
        POSTRANS.PrintZReport(DoChecks, AskUser);
    end;

    procedure VoidLinePressed()
    begin
        POSTRANS.VoidLinePressed();
    end;

    procedure LogoffPressed(closePos: Boolean)
    begin
        POSTRANS.LogoffPressed(closePos);
    end;

    procedure CancelPressed(Hard: Boolean; Requested: Enum "LSC POS Trans. Request Infoc.")
    begin
        POSTRANS.CancelPressed(Hard, Requested);
    end;

    procedure IncExpPressed(AccNo: Code[20])
    begin
        POSTRANS.IncExpPressed(AccNo);
    end;

    procedure StartNewTransaction()
    begin
        POSTRANS.StartNewTransaction();
    end;

    procedure SetTransactionIsCancelCO()
    begin
        POSTRANS.SetTransactionIsCancelCO();
    end;

    procedure ClearGlobs()
    begin
        POSTRANS.ClearGlobs();
    end;

    procedure InsertLogonLogoffTrans(LogAction: Option Logoff,Logon)
    begin
        POSTRANS.InsertLogonLogoffTrans(LogAction);
    end;

    procedure TestNewTransaction(): Boolean
    var
        PosTransaction: Record "LSC POS Transaction";
    begin
        POSTRANS.GetPOSTransaction(PosTransaction);
        exit(ServiceLocator.NewTransactionService().TestNewTransaction(PosTransaction));
    end;

    procedure VoidPostedTransaction(): Boolean
    begin
        exit(POSTRANS.VoidPostedTransaction());
    end;

    procedure TSCheckError(): Boolean
    begin
        exit(POSTRANS.TSCheckError());
    end;

    procedure ProcessReceiptBarcode() Success: Boolean
    begin
        exit(POSTRANS.ProcessReceiptBarcode());
    end;

    procedure OpenNumericKeyboard(Caption: Text; DefaultValue: Text; TriggerNo: Integer)
    begin
        ServiceLocator.TransactionGUI.OpenNumericKeyboard(Caption, DefaultValue, TriggerNo);
    end;

    procedure OpenNumericKeyboard(Caption: Text; KeybType: Integer; DefaultValue: Text; Payload: Text)
    begin
        ServiceLocator.TransactionGUI.OpenNumericKeyboard(Caption, DefaultValue, Payload);
    end;

    procedure MarkPressed()
    begin
        POSTRANS.MarkPressed();
    end;

    procedure CommitPaymentLineEx()
    begin
        POSTRANS.CommitPaymentLineEx();
    end;

    [Obsolete('Use POSView.SetTransactionState(Enum "LSC POS Transaction State") instead.', '29.0')]
    procedure SetPOSState(pSTATE: Code[10])
    var
        PosTransactionContext: Record "LSC POS Transaction Context";
        ToState: Enum "LSC POS Transaction State";
    begin
#pragma warning disable AL0432
        ToState := PosTransactionContext.GetPOSStateEnum(pSTATE);
#pragma warning restore AL0432
        POSTRANS.SetTransactionState(ToState);
    end;

    [Obsolete('Use POSView.SetTransactionState instead.', '29.0')]
    procedure SetPOSState(State: enum "LSC POS Transaction State")
    begin
        POSTRANS.SetTransactionState(State);
    end;

    procedure ScreenDisplay(pText: Text[250])
    begin
        POSTRANS.ScreenDisplay(pText);
    end;

    procedure GetLastTransNo(): Integer
    begin
        exit(POSTRANS.GetLastTransNo());
    end;

    procedure PosConfirm(Txt: Text; YesDefault: Boolean): Boolean
    begin
        exit(ServiceLocator.TransactionGUI.PosConfirm(Txt, YesDefault));
    end;

    procedure PosErrorBanner(ErrorTxt: Text)
    begin
        ServiceLocator.TransactionGUI.PosErrorBanner(ErrorTxt);
    end;

    procedure PosErrorBanner(ErrorTxt: Text; TimeoutSeconds: Integer)
    begin
        ServiceLocator.TransactionGUI.PosErrorBanner(ErrorTxt, TimeoutSeconds);
    end;

    procedure PosMessageBanner(MessageTxt: Text)
    begin
        ServiceLocator.TransactionGUI.PosMessageBanner(MessageTxt);
    end;

    procedure PosMessage(Txt: Text): Boolean
    begin
        exit(ServiceLocator.TransactionGUI.PosMessage(Txt));
    end;

    procedure ErrorBeep(Txt: Text)
    begin
        ServiceLocator.TransactionGUI.ErrorBeep(Txt);
    end;

    procedure MessageBeep(Txt: Text)
    begin
        ServiceLocator.TransactionGUI.MessageBeep(Txt);
    end;

    procedure SelectDefaultMenu()
    begin
        POSTRANS.SelectDefaultMenu();
    end;

    procedure LookUpEx(ExecuteCommand: Boolean; FormID: Code[20]; "Filter": Code[29]; var LookupRecRef: RecordRef): Code[30]
    begin
        exit(POSTRANS.LookUpEx(ExecuteCommand, FormID, "Filter", LookupRecRef));
    end;

    procedure IsNewTransaction(): Boolean
    begin
        exit(POSTRANS.IsNewTransaction());
    end;

    procedure SaleIsReturnSale(): Boolean
    begin
        exit(POSTRANS.SaleIsReturnSale());
    end;

    procedure GetStoreNo(): Code[10]
    begin
        exit(POSTRANS.GetStoreNo());
    end;

    procedure GetPOSTerminalNo(): Code[10]
    begin
        exit(POSTRANS.GetPOSTerminalNo());
    end;

    procedure GetReceiptNo(): Code[20]
    begin
        exit(POSTRANS.GetReceiptNo());
    end;

    procedure GetOutstandingBalance(): Decimal
    begin
        exit(POSTRANS.GetOutstandingBalance());
    end;

    procedure GetStaffID(): Code[20]
    begin
        exit(POSTRANS.GetStaffID());
    end;

    procedure GetPosInfoText1(): Text
    begin
        exit(POSTRANS.GetPosInfoText1());
    end;

    procedure AvailabilityModeOn(): Boolean
    begin
        exit(POSTRANS.AvailabilityModeOn());
    end;

    procedure SetPosInfoText1(pText: Text)
    begin
        POSTRANS.SetPosInfoText1(pText);
    end;

    procedure GetPosInfoText2(): Text
    begin
        exit(POSTRANS.GetPosInfoText2());
    end;

    procedure SetPosInfoText2(pText: Text)
    begin
        POSTRANS.SetPosInfoText2(pText);
    end;

    procedure GetFunctionMode(): Code[20]
    begin
        exit(POSTRANS.GetFunctionMode());
    end;

    procedure SetCurrInput(var pCurrInput: Text)
    begin
        POSTRANS.SetCurrInput(pCurrInput);
    end;

    procedure SetTransNo(var TransNoIn: Integer)
    begin
        POSTRANS.SetTransNo(TransNoIn);
    end;

    procedure GetStateTxt(): Code[30]
    begin
        exit(POSTRANS.GetStateTxt());
    end;

    procedure InputMemberCard(CardNo: Text)
    begin
        POSTRANS.InputMemberCard(CardNo);
    end;

    procedure UpdatedCOWithDeliveryDate(RequestedDeliveryDate: Date)
    begin
        POSTRANS.UpdatedCOWithDeliveryDate(RequestedDeliveryDate);
    end;

    procedure GetMemberContactAddress(): Text
    begin
        exit(POSTransactionMember().Address());
    end;

    procedure GetMemberAccountNo(): Text
    begin
        exit(POSTransactionMember().AccountNo());
    end;

    procedure GetMemberContactNo(): Text
    begin
        exit(POSTransactionMember().ContactNo());
    end;

    procedure GetMemberContactName_Caption(): Text[50]
    begin
        exit(POSTransactionMember().ContactName_Caption());
    end;

    procedure GetMemberContactPostCode_Caption(): Text[50]
    begin
        exit(POSTransactionMember().ContactPostCode_Caption());
    end;

    procedure CheckMemberCard(): Boolean
    begin
        exit(POSTRANS.CheckMemberCard());
    end;

    procedure UpdateContext()
    begin
        POSTRANS.UpdateContext();
    end;

    procedure EditMemberContact()
    begin
        POSTRANS.EditMemberContact();
    end;

    procedure GetStoreSetup()
    begin
        POSTRANS.GetStoreSetup();
    end;

    procedure LoadPosTrans(pReceiptNo: Code[20])
    begin
        POSTRANS.LoadPosTrans(pReceiptNo);
    end;

    procedure LoadPosTrans(pReceiptNo: Code[20]; suppressError: Boolean)
    begin
        POSTRANS.LoadPosTrans(pReceiptNo, suppressError);
    end;

    procedure GetGlobalMenuLine(var GlobalMenuLineOut: Record "LSC POS Menu Line")
    begin
        POSTRANS.GetGlobalMenuLine(GlobalMenuLineOut);
    end;

    [Obsolete('Use PosView.Login or PosView.LoginEx instead for logging in, this method misleadingly only triggered EventSubscribers', '28.0')]
    procedure LoginEx()
    var
        ReturnValue, IsHandled : Boolean;
    begin
        POSTRANS.TriggerOnBeforeLogin(ReturnValue, IsHandled);
    end;

    procedure UpdateGlobalMemberInformation(MemberCardNo: Text[100]): Boolean
    begin
        exit(POSTransactionMember().LoadMemberInfo(MemberCardNo));
    end;

    procedure ChangeQtyPressedEx()
    begin
        POSTRANS.ChangeQtyPressedEx();
    end;

    procedure ClearInfoAndInfoUtil()
    begin
        POSTRANS.ClearInfoAndInfoUtil();
    end;

    procedure SetPOSTransaction(PosTransIn: Record "LSC POS Transaction")
    begin
        POSTRANS.SetPOSTransaction(PosTransIn);
    end;

    procedure GetPOSTransaction(var PosTransOut: Record "LSC POS Transaction")
    begin
        POSTRANS.GetPOSTransaction(PosTransOut);
    end;

    procedure SetNewLine(NewLineIn: Record "LSC POS Trans. Line")
    begin
        POSTRANS.SetNewLine(NewLineIn);
    end;

    procedure SetAmtAndBalance(AmountInCurrencyIn: Decimal; PaymentAmountIn: Decimal; BalanceIn: Decimal);
    begin
        POSTRANS.SetAmtAndBalance(AmountInCurrencyIn, PaymentAmountIn, BalanceIn);
    end;

    procedure GetAmtAndBalance(var AmountInCurrencyOut: Decimal; var PaymentAmountOut: Decimal; var BalanceOut: Decimal);
    begin
        POSTRANS.GetAmtAndBalance(AmountInCurrencyOut, PaymentAmountOut, BalanceOut);
    end;

    procedure SetInfoTextDescription(InfoTextDescIn: text; InfoTextDesc2In: text)
    begin
        POSTRANS.SetInfoTextDescription(InfoTextDescIn, InfoTextDesc2In);
    end;

    procedure GetInfoTextDescription(var InfoTextDescOut: text; var InfoTextDesc2Out: text)
    begin
        POSTRANS.GetInfoTextDescription(InfoTextDescOut, InfoTextDesc2Out);
    end;

    procedure SetSkipActionsInTotDiscAmPressed(SkipActionsInTotDiscAmPressedIn: Boolean)
    begin
        POSTRANS.SetSkipActionsInTotDiscAmPressed(SkipActionsInTotDiscAmPressedIn);
    end;

    procedure GetSkipActionsInTotDiscAmPressed(var SkipActionsInTotDiscAmPressedOut: Boolean)
    begin
        POSTRANS.GetSkipActionsInTotDiscAmPressed(SkipActionsInTotDiscAmPressedOut);
    end;

    procedure IsPosActionTriggerActive(ActionTriggerNo: Integer): Boolean
    begin
        exit(POSTRANS.IsPosActionTriggerActive(ActionTriggerNo));
    end;

    [Obsolete('This function has been obsoleted. This functionality has been moved to the AU localization extension.', '28.0')]
    procedure OverridePLBItem()
    begin
#pragma warning disable AL0432
        POSTRANS.OverridePLBItem();
#pragma warning restore AL0432
    end;

    [Obsolete('This function has been obsoleted. This functionality has been moved to the AU localization extension.', '28.0')]
    procedure UpdateRestrictedFlag()
    begin
        //POSTRANS.UpdateRestrictedFlag();
    end;

    [Obsolete('This function has been obsoleted. This functionality has been moved to the AU localization extension.', '28.0')]
    procedure GetPLBFlag(PaymentAmount: Decimal): Boolean
    begin
        //exit(POSTRANS.GetPLBFlag(PaymentAmount));
    end;

    [Obsolete('This function has been obsoleted. This functionality has been moved to the AU localization extension.', '28.0')]
    procedure CDCCardPayment(var CardEntry: Record "LSC POS Card Entry"): Boolean
    begin
#pragma warning disable AL0432
        exit(POSTRANS.CDCCardPayment(CardEntry));
#pragma warning restore AL0432
    end;

    [Obsolete('This function has been obsoleted. This functionality has been moved to the AU localization extension.', '28.0')]
    procedure GetMerchantoverrideFlag(): Boolean
    begin
#pragma warning disable AL0432
        exit(POSTRANS.GetMerchantoverrideFlag());
#pragma warning restore AL0432
    end;

    procedure GetChangeTender(): Boolean
    begin
        exit(POSTRANS.GetChangeTender());
    end;

    procedure SetLineRec(NewLineRec: Record "LSC POS Trans. Line")
    begin
        POSTRANS.SetLineRec(NewLineRec);
    end;

    [Obsolete('This function has been obsoleted. This functionality has been moved to the AU localization extension.', '28.0')]
    procedure ClearOverridePLBItem()
    begin
#pragma warning disable AL0432
        POSTRANS.ClearOverridePLBItem();
#pragma warning restore AL0432
    end;

    [Obsolete('This procedure is obsolete pending and will be removed in a future version.', '28.0')]
    procedure GetTenderType(): Text[20]
    begin
    end;

    [Obsolete('This procedure is obsolete pending and will be removed in a future version.', '28.0')]
    procedure SetEBTTenderType(TenderType: Code[10])
    begin
    end;

    procedure SetCOWasCreated(COCreated: Boolean)
    begin
        POSTRANS.SetCOWasCreated(COCreated);
    end;

    procedure SetCOTotalHasBeenPressed(COTotalPressed: Boolean)
    begin
        POSTRANS.SetCOTotalHasBeenPressed(COTotalPressed);
    end;

    procedure SetVendorSourcing(VendorSourcing_p: Boolean)
    begin
        POSTRANS.SetVendorSourcing(VendorSourcing_p);
    end;

    procedure CustomerOrderPostShipOrder(DocId: Code[20]; var CustomerOrderLines_Temp: Record "LSC Customer Order Line" temporary)
    begin
        POSTRANS.CustomerOrderPostShipOrder(DocId, CustomerOrderLines_Temp);
    end;

    procedure InsertTmpTransaction(NewLogin: Boolean)
    begin
        POSTRANS.InsertTmpTransaction(NewLogin);
    end;

    procedure CheckForCODepositRemainingAmount(): Decimal
    begin
        exit(POSTRANS.CheckForCODepositRemainingAmount());
    end;

    procedure ChangeSalesType(SalesTypeIn: Code[20]; Command: Code[20])
    begin
        POSTRANS.ChangeSalesType(SalesTypeIn, Command);
    end;

    procedure ChangeBackAmount(): Decimal
    begin
        exit(POSTRANS.ChangeBackAmount());
    end;

    [Obsolete('Use POSView.GetTransactionState() instead.', '29.0')]
    procedure GetPosState(): Code[10]
    var
        POSView: Codeunit "LSC POS View";
    begin
        if POSView.GetTransactionState() = "LSC POS Transaction State"::START then
            exit('');
        exit(CopyStr(Format(POSView.GetTransactionState()), 1, 10));
    end;

    [Obsolete('Use POSView.GetTransactionState() instead.', '29.0')]
    procedure GetPosStateEnum(): Enum "LSC POS Transaction State"
    begin
        exit(POSTRANS.GetTransactionState());
    end;

    procedure ClearPOSTransaction()
    begin
        POSTRANS.ClearPOSTransaction();
    end;

    procedure ValidatePriceCheckPhase2(var Price: Decimal)
    begin
        POSTRANS.ValidatePriceCheckPhase2(Price);
    end;

    procedure InfoKeyPressed(var MenuLine: Record "LSC POS Menu Line")
    begin
        POSTRANS.InfoKeyPressed(MenuLine);
    end;

    procedure IsInfocodeAllowMSR(): Boolean
    begin
        exit(POSTRANS.IsInfocodeAllowMSR());
    end;

    procedure NegAdjPressed()
    begin
        POSTRANS.NegAdjPressed();
    end;

    procedure PaymentIntoAccountPressed(Tender: Code[10])
    begin
        POSTRANS.PaymentIntoAccountPressed(Tender);
    end;

    procedure ProcessCustomer(pChangeState: Boolean)
    begin
        POSTRANS.ProcessCustomer(pChangeState);
    end;

    procedure SuspendPressed(SaleType: Code[20])
    begin
        POSTRANS.SuspendPressed(SaleType);
    end;

    procedure PrintLastSlipCopy()
    begin
        POSTransactionPrint().PrintSlipCopy(true);
    end;

    procedure FlushData(pSkipUpdate: Boolean)
    begin
        POSTransactionDiscounts().FlushData(pSkipUpdate);
    end;

    procedure ItemNoPressed()
    begin
        POSTRANS.ItemNoPressed();
    end;

    procedure InitNewLine()
    begin
        POSTRANS.InitNewLine();
    end;

    procedure ProcessSalesPerson()
    begin
        POSTRANS.ProcessSalesPerson();
    end;

    procedure VoidSuspendedTrans(pReceiptNo: Code[20])
    begin
        POSTRANS.VoidSuspendedTrans(pReceiptNo);
    end;

    procedure CheckInfoCode(Module: Code[10]): Boolean
    begin
        exit(POSTRANS.CheckInfoCode(Module));
    end;

    procedure ProcessExternalCommand(POSMenuLineIn: Record "LSC POS Menu Line")
    begin
        POSTRANS.ProcessExternalCommand(POSMenuLineIn);
    end;

    procedure ConfirmOrderPressed(StartFromBeginning: Boolean)
    begin
        POSTRANS.ConfirmOrderPressed(StartFromBeginning);
    end;

    procedure UseTransaction(NewTrans: Code[20]; UpdDisp: Boolean)
    begin
        POSTRANS.UseTransaction(NewTrans, UpdDisp);
    end;

    procedure GetSelectLineNoBeforePLUKEYPressed(): Integer
    begin
        exit(POSTRANS.GetSelectLineNoBeforePLUKEYPressed());
    end;

    procedure PickUpWarning(TransactionHeader: Record "LSC Transaction Header")
    begin
        POSTRANS.PickUpWarning(TransactionHeader);
    end;

    procedure ClearPluCheckPriceAndVariant()
    begin
        POSTRANS.ClearPluCheckPriceAndVariant();
    end;

    procedure TSSendUnsentTransactions()
    begin
        POSTRANS.TSSendUnsentTransactions();
    end;

    procedure ClearInput()
    begin
        POSTRANS.ClearInput();
    end;

    procedure DiscPrPressedEx(Dec: Decimal)
    begin
        POSTRANS.DiscPrPressedEx(Dec);
    end;

    procedure InsertCouponLine(CouponBarcode: Code[22]; CouponHeader: Record "LSC Coupon Header"; IssueOrUse: Integer; AutomaticallyCreated: Boolean; DiscountType: Integer; DiscountValue: Decimal)
    begin
        POSTRANS.InsertCouponLine(CouponBarcode, CouponHeader, IssueOrUse, AutomaticallyCreated, DiscountType, DiscountValue)
    end;

    procedure PrintSlipCopy()
    begin
        POSTransactionPrint().PrintSlipCopy(false);
    end;

    Procedure VoidPressed()
    begin
        POSTRANS.VoidPressed();
    end;

    procedure UpdateLineInfo()
    begin
        POSTRANS.UpdateLineInfo();
    end;

    procedure CommitPaymentLine(var pCardEntry: Record "LSC POS Card Entry")
    begin
        POSTRANS.CommitPaymentLine(pCardEntry);
    end;

    procedure IsCustomerOrderPrepaid(): Boolean
    begin
        exit(POSTRANS.IsCustomerOrderPrepaid());
    end;

    procedure ProcessAddBenefitsEx(var TransBenefitCollectBuffer: Record "LSC Trans. Disc. Benefit Entry" temporary)
    begin
        POSTRANS.ProcessAddBenefitsEx(TransBenefitCollectBuffer);
    end;

    procedure TenderOp(Type: Integer): Boolean
    begin
        exit(POSTRANS.TenderOp(Type));
    end;

    procedure ProcessInfoCode(SubCode: Code[20]; CodeIsSet: Boolean; Requested: Enum "LSC POS Trans. Request Infoc."; InfocodeOnHeader: Boolean)
    begin
        POSTRANS.ProcessInfoCode(SubCode, CodeIsSet, Requested, InfocodeOnHeader);
    end;

    procedure SetLastItemNo(pItemNo: Code[20])
    begin
        POSTRANS.SetLastItemNo(pItemNo);
    end;

    procedure SetInfoFunction(NewInfoFunction: Code[10])
    begin
        POSTRANS.SetInfoFunction(NewInfoFunction);
    end;

    procedure SetStartFunction(NewStartFunction: code[20])
    begin
        POSTRANS.SetStartFunction(NewStartFunction);
    end;

    procedure AskForDataEntryNo()
    begin
        POSTRANS.AskForDataEntryNo();
    end;

    procedure ProcessAddBenefits(lFunctionMode: Enum "LSC POS Command")
    begin
        POSTRANS.ProcessAddBenefits(lFunctionMode);
    end;

    procedure FinalizeDeferredCOCreateAfterBenefits()
    begin
        POSTRANS.FinalizeDeferredCOCreateAfterBenefits();
    end;

    procedure GetNewLine(var NewLineOut: Record "LSC POS Trans. Line")
    begin
        POSTRANS.GetNewLine(NewLineOut);
    end;

    procedure RefundLookUp(RefundLookUp: Record "LSC Transaction Header"; pNewReceiptNo: Code[20])
    begin
        POSTRANS.RefundLookUp(RefundLookUp, pNewReceiptNo);
    end;

    procedure UOMPopUp(POSTransLine: Record "LSC POS Trans. Line"): Code[10]
    begin
        exit(POSTRANS.UOMPopUp(POSTransLine));
    end;

    procedure ChangeUnitOfMeasurePressedEx(UOMCode: Code[10])
    begin
        POSTRANS.ChangeUnitOfMeasurePressedEx(UOMCode);
    end;

    procedure DisplayTotals()
    begin
        POSTRANS.DisplayTotals();
    end;

    procedure CleanupCustomer()
    begin
        POSTRANS.CleanupCustomer();
    end;

    procedure ReCalcTotalDiscount()
    begin
        POSTransLine.ReCalcTotalDiscount();
    end;

    procedure SetPaymentAmountAndCount(PaymentAmountIn: Decimal; PaymentCountIn: Integer)
    begin
        POSTRANS.SetPaymentAmountAndCount(PaymentAmountIn, PaymentCountIn);
    end;

    [Obsolete('This event has been moved to codeunit "LSC Training Service".', '28.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnBeforeTrainingPressed()
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC Training Service".', '28.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnAfterTrainingPressed()
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC Safe Management Events".', '28.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnAfterTDPressedPOSTEDState(var TransactionHeader: Record "LSC Transaction Header")
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC Safe Management Events".', '28.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnAfterBagorSafeNoPressedOnClosePanel(BagType: Text[100]; PosCashDecl: Record "LSC POS Cash Declaration");
    begin
    end;

    [Obsolete('Use OnBeforeInsertCouponPaymentLine (Note: new function name) in codeunit "LSC POS Transaction Events" instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnBeforeInsertPaymentLine(var Rec: Record "LSC POS Transaction"; var PaymentAmount: Decimal; CouponBarcode: Code[22])
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC POS Transaction Events".', '28.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnBeforeValidateQuantity(var NewQuantity: Decimal; var Line: Record "LSC POS Trans. Line"; var Proceed: Boolean; StoreNo: Code[10]; Scanned: Boolean)
    begin
    end;

    [Obsolete('Not used anymore. Not possible to Void Collected lines.', '26.1')]
    [IntegrationEvent(false, false)]
    internal procedure UpdateCOStatusWhenVoidingCollect(CustomerOrderID: Code[20]; TerminalNo: Code[10]; CoLinesToBeVoided: List of [integer]; LineRec: Record "LSC POS Trans. Line")
    begin
    end;

    [Obsolete('Use OnItemNoPressed in codeunit "LSC POS Transaction Events" instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnItemNoPressed(REC: Record "LSC POS Transaction"; CurrInput: Text; var Handled: Boolean)
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC POS Transaction Events".', '28.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnProcessRefundSelection(OriginalTransaction: Record "LSC Transaction Header"; var POSTransaction: Record "LSC POS Transaction"; isPostVoid: Boolean)
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC POS Transaction Events".', '28.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnBeforeProcessKeyBoardResult(Payload: Text; InputValue: Text; ResultOK: Boolean; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC POS Transaction Events".', '28.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnBeforeInfocodeRequestOnLine(InfoUtil: Codeunit "LSC POS Infocode Utility"; Requested: Enum "LSC POS Trans. Request Infoc."; var PosTransLine: Record "LSC POS Trans. Line"; var Handled: Boolean)
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC POS Transaction Events".', '28.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnAfterKeyboardTriggerToProcess(InputValue: Text; KeyboardTriggerToProcess: Integer; var Rec: Record "LSC POS Transaction"; var IsHandled: Boolean; ResultOk: Boolean)
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC POS Transaction Events".', '28.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnBeforePostTransaction(var Rec: Record "LSC POS Transaction"; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC POS Transaction Events".', '28.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCheckVATSetups(POSTransaction: Record "LSC POS Transaction"; Item: Record Item; var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC POS Transaction Events".', '28.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnProcessBlankInfoDisplayOption(Info: Record "LSC Infocode"; POSTerminal: Record "LSC POS Terminal"; CurrInput: Text; var Handled: Boolean)
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC POS Transaction Events".', '28.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnTenderKeyPressedExStoreMismatch(ErrorMessage: Text; CurrentStore: Code[10]; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC POS Transaction Events".', '28.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnInitStoreMismatch(ErrorMessage: Text; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('Use OnBeforeInsertPayment_TenderKeyPressedEx in codeunit "LSC POS Transaction Events" instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnBeforeInsertPayment_TenderKeyPressedEx(var POSTransaction: Record "LSC POS Transaction"; var CustomerOrderHeader_Temp: Record "LSC Customer Order Header" temporary;
                                                        var CustomerOrderLine_Temp: Record "LSC Customer Order Line" temporary; var CustomerOrderDiscountLine_Temp: Record "LSC CO Discount Line" temporary;
                                                        var PrepayCustomerOrder: Boolean; var COWasCreated: Boolean)
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC POS Transaction Events".', '28.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnBeforeRefundLookup(var RefundTransaction: Record "LSC Transaction Header"; TransactionHeader: Record "LSC Transaction Header"; var IsHandled: Boolean; var LookupID: Code[20])
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC POS Transaction Events".', '28.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnBeforeInsertTransDiscPercent(var LineRec: Record "LSC POS Trans. Line")
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC POS Transaction Events".', '28.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnBeforeSetState(var Rec: Record "LSC POS Transaction")
    begin
    end;

    [Obsolete('This event has been obsoleted. Use event OnAfterAdjustingDiscountAmount in codeunit "LSC POS Transaction Events" instead.', '28.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnAfterAdjustAmount(var LineRec: Record "LSC POS Trans. Line"; var AmDec: Decimal; var PayAmount: Boolean)
    begin
    end;

    [Obsolete('This event is not called anymore and has been obsoleted.', '28.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnBeforeAdjustAmountToShowOnTenderKey(var REC: Record "LSC POS Transaction"; TenderTypeCode: Code[10]; var PaymentAmount: Decimal)
    begin
    end;

    [Obsolete('Use OnBeforeOpenNumericKeyboardOnTenderKey in codeunit "LSC POS Transaction Events" instead. Note: This event is NOT called before Voucher payment for that use OnBeforeVoucherOpenNumericKeyboard instead. If PaymentAmountToShow is any value other than 0 that value will be used to display in the keyboard', '28.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnBeforeOpenNumericKeyboardOnTenderKey(var REC: Record "LSC POS Transaction"; TenderTypeCode: Code[10]; var PaymentAmount: Decimal; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC POS Transaction Events".', '28.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnBeforeValidateDiscIncomeExpence(var LineRec: Record "LSC POS Trans. Line"; POSMenuLine: Record "LSC POS Menu Line")
    begin
    end;

    [Obsolete('Use OnAfterProcessAddBenefitsEx in codeunit "LSC POS Transaction Events" instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnBeforeProcessAddBenefitsEx(var TransBenefitCollectBuffer: Record "LSC Trans. Disc. Benefit Entry" temporary; var CurrFuncMode_g: Code[20]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterProcessAddBenefitsEx in codeunit "LSC POS Transaction Events" instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterProcessAddBenefitsEx(var TransBenefitCollectBuffer: Record "LSC Trans. Disc. Benefit Entry" temporary; var POSTransLine: Record "LSC POS Trans. Line"; var CurrFuncMode_g: Code[20])
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC POS Transaction Events".', '28.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnDifferentDiscGroup(var PosTransaction: Record "LSC POS Transaction")
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC POS Transaction Events".', '28.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnAfterClearGlobs()
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC POS Transaction Events".', '28.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnAfterRetrieveSusp(Var PosTransaction: Record "LSC POS Transaction")
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC POS Transaction Events".', '28.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnBeforeFindPOSTrLineCHSALESTYPELINES()
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC POS Transaction Events".', '28.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnBeforeFindPOSTrLineCHSALESTYPETRANS()
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC POS Transaction Events".', '28.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnBeforeAddOffers()
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeInputValidateCusInvNoInp_InvPmtAmt in codeunit "LSC POS Transaction Events" instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeInputValidateCusInvNoInp_InvPmtAmt(var ValidateCusInvNoInp_InvPmtAmt: Text; var IsHandled: Boolean; var ReturnValue: Boolean; var CurrInput: Text)
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC POS Transaction Events".', '28.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnBeforeLookup(var FormID: Code[20])
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC POS Transaction Events".', '28.0')]
    [IntegrationEvent(true, false)]
    internal procedure OnAfterItemLine2(var LineRec: Record "LSC POS Trans. Line"; var NewLine: Record "LSC POS Trans. Line")
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC POS Transaction Events". Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    [IntegrationEvent(true, false)]
    internal procedure OnDiscAmtPressed(var LineRec: Record "LSC POS Trans. Line"; var IsHandled: Boolean; DecPr: Decimal; var PayAmount: Boolean; var CurrInput: Text)
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC POS Transaction Events".', '28.0')]
    [IntegrationEvent(true, false)]
    internal procedure OnBeforeDiscPrPressed(var LineRec: Record "LSC POS Trans. Line"; var IsHandled: Boolean; Dec: Decimal)
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC POS Transaction Events".', '28.0')]
    [IntegrationEvent(true, false)]
    internal procedure OnAfterDiscPrPressed(var LineRec: Record "LSC POS Trans. Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(true, false)]
    [Obsolete('Use OnAfterInitNewLineV2 that has been moved to table "LSC POS Trans. Line". Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterInitNewLine(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text)
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC POS Transaction Events".', '28.0')]
    [IntegrationEvent(true, false)]
    internal procedure OnBeforeProcessScannerInput(var pScanInput: Text; StoreSetup: Record "LSC Store")
    begin
    end;

    [IntegrationEvent(true, false)]
    [Obsolete('Use OnBeforeValidateChangeQty in codeunit "LSC POS Transaction Events" instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeValidateChangeQty(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var Proceed: Boolean; var ErrorText: Text[250])
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC POS Transaction Events".', '28.0')]
    [IntegrationEvent(true, false)]
    internal procedure OnBeforeItemNoPressedInProcessBarCode(BarcodeMask: Record "LSC Barcode Mask"; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC POS Transaction Events".', '28.0')]
    [IntegrationEvent(true, false)]
    internal procedure OnBeforeValidateInputEx(BarcodeMask: Record "LSC Barcode Mask"; FunctionSetup: Record "LSC POS Command"; OkNewInput: Boolean; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC POS Transaction Events".', '28.0')]
    [IntegrationEvent(true, false)]
    internal procedure OnBeforeCouponPressed(POSTransaction: Record "LSC POS Transaction"; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC POS Transaction Events".', '28.0')]
    [IntegrationEvent(true, false)]
    internal procedure OnBeforeCreatingItemLineProcessAddBenefitsEx(POSTransaction: Record "LSC POS Transaction"; var TransBenefitCollectBuffer: Record "LSC Trans. Disc. Benefit Entry"; CurrValCode: Code[10]; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC POS Transaction Events".', '28.0')]
    [IntegrationEvent(true, false)]
    internal procedure OnBeforeApplyCouponsToTransactionOnTotalPressed(POSTransaction: Record "LSC POS Transaction"; CollectingOrder: Boolean)
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC POS Transaction Events".', '28.0')]
    [IntegrationEvent(true, false)]
    internal procedure OnBeforePeriodicDiscAndAdditionalBenefitCalcOnTotalPressed(POSTransaction: Record "LSC POS Transaction"; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC POS Transaction Events".', '28.0')]
    [IntegrationEvent(true, false)]
    internal procedure OnBeforeAssigningSalesStaff(POSTransaction: Record "LSC POS Transaction"; PosFuncProfile: Record "LSC POS Func. Profile"; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC POS Transaction Events".', '28.0')]
    [IntegrationEvent(true, false)]
    internal procedure OnBeforeCheckIfZReportPrinted(var StoreSetup: Record "LSC Store"; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeVoucherOpenNumericKeyboard in codeunit "LSC POS Transaction Events instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeVoucherOpenNumericKeyboard(var REC: Record "LSC POS Transaction"; TenderTypeCode: Code[10]; var PaymentAmount: Decimal; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC POS Transaction Events".', '28.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnBeforeAskForLotNo(Var POSTransaction: Record "LSC POS Transaction"; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC POS Transaction Events".', '28.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnBeforeEditMemberContactOK(pCloseCommand: Text; pMemberCardNo: Text; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeValidateSerialLotInput in codeunit "LSC POS Transaction Events" instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeValidateSerialLotInput(var LotNo: Code[20]; var SerialNo: Code[20]; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC POS Transaction Events".', '28.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnBeforeProcessLookupResult(LookupIDandFilter: Text; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC POS Transaction Events".', '28.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCopyTransRefundInfo(var RefundTrans: Record "LSC Transaction Header")
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC POS Transaction Events".', '28.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnBeforeSetCurrentLine(var NLine: Record "LSC POS Trans. Line"; pLineNo: Integer; var IsHandled: Boolean)
    begin
    end;

    procedure PostInvoicePressed()
    begin
        POSTRANS.PostInvoicePressed();
    end;

    procedure ValidateCustomer()
    begin
        POSTRANS.ValidateCustomer();
    end;

    procedure AskForCustomer()
    begin
        POSTRANS.AskForCustomer();
    end;

    procedure ProcessCoupon(var ErrorMsg: Text[250]; ScannedCouponCode: Code[22]; pLineRec: Record "LSC POS Trans. Line"): Boolean
    begin
        exit(POSTRANS.ProcessCoupon(ErrorMsg, ScannedCouponCode, pLineRec));
    end;

    procedure CouponResetReservation(POSTransLine: Record "LSC POS Trans. Line")
    begin
        POSTRANS.CouponResetReservation(POSTransLine);
    end;

    procedure MultiplyMinusPressed()
    begin
        POSTRANS.MultiplyMinusPressed();
    end;

    procedure TextPressed(Text: Text)
    begin
        POSTRANS.TextPressed(Text);
    end;

    procedure PluKeyPressed(PluNo: Text)
    begin
        POSTRANS.PluKeyPressed(PluNo);
    end;

    procedure CopyTransaction(var Transaction: Record "LSC Transaction Header")
    begin
        POSTRANS.CopyTransaction(Transaction);
    end;

    procedure TotDiscAmPressed(Value: Text[30]; TotAmount: Boolean; InfocodeCheck: Boolean)
    begin
        POSTRANS.TotDiscAmPressed(Value, TotAmount, InfocodeCheck);
    end;

    procedure TotDiscPrPressed(Value: Text[30]; InfocodeCheck: Boolean)
    begin
        POSTRANS.TotDiscPrPressed(Value, InfocodeCheck);
    end;

    procedure VoidCard(VoidCardEntry: Record "LSC POS Card Entry"; var pCardEntryNo: Integer; var pErrorReason: Text): Boolean
    begin
        POSTRANS.VoidCard(VoidCardEntry, pCardEntryNo, pErrorReason);
    end;

    procedure WriteMgrStatus()
    begin
        POSTRANS.WriteMgrStatus();
    end;

    [Obsolete('Use "LSC POS OPOS Utility".OpenDrawer instead', '27.0')]
    procedure OpenDrawerEx(RoleID: Code[10]; SuppressAlerts: Boolean)
    var
        OposUtil: Codeunit "LSC POS OPOS Utility";
        PosSession: Codeunit "LSC POS Session";
    begin
        OposUtil.OpenDrawer(RoleID, SuppressAlerts, PosSession.Terminal()."Open drawer then print");
    end;

    procedure SelectCustPressed(pCustomerNo: Code[20])
    begin
        POSTRANS.SelectCustPressed(pCustomerNo);
    end;

    procedure ValidateDisc(): Boolean
    begin
        exit(POSTRANS.ValidateDisc());
    end;

    procedure TextLinkedPressed(Text: Text[100])
    begin
        POSTRANS.TextLinkedPressed(Text);
    end;

    procedure ProcessKDSCheckInputOnPosting(ReceiptNo: Code[20])
    begin
        POSTransactionFunctions().ProcessKDSCheckInputOnPosting(ReceiptNo);
    end;

    procedure RetSuspendedPressedEx(ReceiptNo: Text)
    begin
        POSTRANS.RetSuspendedPressedEx(ReceiptNo);
    end;

    procedure InsertItemLine()
    begin
        POSTRANS.InsertItemLine();
    end;

    procedure CouponPressed()
    begin
        POSTRANS.CouponPressed();
    end;

    procedure NextItemPhase()
    begin
        POSTRANS.NextItemPhase();
    end;

    procedure ZReportSuspendProcess(var NoSuspPOSTransactionsVoided: Integer): Boolean
    begin
        POSTRANS.ZReportSuspendProcess(NoSuspPOSTransactionsVoided);
    end;

    procedure RetSuspendedPressed(pReceiptNo: Text)
    begin
        POSTRANS.RetSuspendedPressed(pReceiptNo);
    end;

    procedure SetErrorCheck()
    begin
        POSTRANS.SetErrorCheck();
    end;

    procedure SetStaffID(pStaffID: Code[20])
    begin
        POSTRANS.SetStaffID(pStaffID);
    end;

    procedure PrintCardSlips(cardSlipNo: Text)
    var
        PosTransaction: Record "LSC POS Transaction";
    begin
        POSTRANS.GetPOSTransaction(PosTransaction);
        EFT().PrintCardSlips(PosTransaction, cardSlipNo);
    end;

    procedure SetInfoPhase(NewInfoPhase: Integer)
    begin
        POSTRANS.SetInfoPhase(NewInfoPhase);
    end;

    procedure NextInfoPhase()
    begin
        POSTRANS.NextInfoPhase();
    end;

    procedure ValidateInfo(): Boolean
    begin
        exit(POSTRANS.ValidateInfo());
    end;

    procedure SetFunctionMode(PosCommand: Enum "LSC POS Command")
    begin
        POSTRANS.SetFunctionMode(PosCommand);
    end;

    procedure SetCustomerOrderForEdit(CloseCommand: Code[20]; var COHeaderForPosTransTemp: Record "LSC Customer Order Header" temporary; var COPaymentForPosTransTemp: Record "LSC Customer Order Payment" temporary)
    begin
        POSTRANS.SetCustomerOrderForEdit(CloseCommand, COHeaderForPosTransTemp, COPaymentForPosTransTemp);
    end;

    procedure SetCustomerOrderInfo(var COHeaderForPosTransTemp: Record "LSC Customer Order Header" temporary; var COPaymentForPosTransTemp: Record "LSC Customer Order Payment" temporary)
    begin
        POSTRANS.SetCustomerOrderInfo(COHeaderForPosTransTemp, COPaymentForPosTransTemp);
    end;

    procedure TestCustomer(CustomerNo: Code[20]; KeyboardAmount: Boolean; Charge: Boolean): Boolean
    begin
        POSTRANS.TestCustomer(CustomerNo, KeyboardAmount, Charge);
    end;

    procedure LookUp(ExecuteCommand: Boolean; FormID: Code[20]; "Filter": Code[29])
    begin
        POSTRANS.LookUp(ExecuteCommand, FormID, Filter);
    end;

    procedure GetCurrInput(): Text
    begin
        exit(POSTRANS.GetCurrInput());
    end;

    procedure ValidateSerialNo(var ErrorText: Text[250]): Boolean
    begin
        exit(POSTRANS.ValidateSerialNo(ErrorText));
    end;

    procedure ValidateLotNo(var ErrorText: Text[250]): Boolean
    begin
        exit(POSTRANS.ValidateLotNo(ErrorText));
    end;

    procedure GetOrderPressed(SalesType: Code[20])
    begin
        POSTRANS.GetOrderPressed(SalesType);
    end;

    procedure GetCustomerNo(): Code[20]
    begin
        exit(POSTRANS.GetCustomerNo());
    end;

    procedure AskForLotNo()
    begin
        POSTRANS.AskForLotNo();
    end;

    procedure GetGlobalSalesType(): Code[20]
    begin
        exit(POSTRANS.GetGlobalSalesType());
    end;

    procedure ValidateSerialLotInput()
    begin
        POSTRANS.ValidateSerialLotInput();
    end;

    procedure GetMemberContactName(): Text
    begin
        exit(POSTransactionMember().ContactName());
    end;

    procedure GetMemberContactPostCode(): Text
    begin
        exit(POSTransactionMember().PostCode());
    end;

    procedure GetMemberContactCity(): Text
    begin
        exit(POSTransactionMember().City());
    end;

    procedure GetMemberContactAddress2(): Text
    begin
        exit(POSTransactionMember().Address2());
    end;

    procedure GetCheckMemberCard(var Rec: Record "LSC POS Transaction"; var ErrorText: Text): Boolean
    begin
        exit(POSTransactionMember().CheckMemberCard(Rec, ErrorText));
    end;

    #region Service Locator Accessors

    local procedure POSTransactionFunctions(): Interface "LSC IPOSTransactionFunctions"
    begin
        exit(ServiceLocator.POSTransactionFunctions());
    end;

    local procedure POSTransactionPrint(): Interface "LSC IPOSTransactionPrint"
    begin
        exit(ServiceLocator.POSTransactionPrint());
    end;

    local procedure POSTransactionDiscounts(): Interface "LSC IPOSTransactionDiscounts"
    begin
        exit(ServiceLocator.POSTransactionDiscounts());
    end;

    local procedure POSTransactionMember(): Interface "LSC IPOSTransactionMember"
    begin
        exit(ServiceLocator.POSTransactionMember());
    end;

    local procedure EFT(): Interface "LSC ITransactionEFT"
    begin
        exit(ServiceLocator.TransactionEFT);
    end;

    #endregion
}