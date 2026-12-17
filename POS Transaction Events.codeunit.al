codeunit 99001574 "LSC POS Transaction Events"
{

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeClose(var POSTransaction: Record "LSC POS Transaction"; var FromStart: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterClose(var POSTransaction: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeStartNewTransaction(var POSTransaction: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterStartNewTransaction(var POSTransaction: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeFloat(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeTenderOp(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterRefundPressed(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeTotDiscPrV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeTotDiscPr(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterTotDiscPrV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterTotDiscPr(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeTotDiscAmV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeTotDiscAm(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterTotDiscAmV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterTotDiscAm(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeChangePriceV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeChangePrice(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterChangePriceV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterChangePrice(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeTotalExecuted(var POSTransaction: Record "LSC POS Transaction"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterTotalExecuted(var POSTransaction: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeChangeQtyV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeChangeQty(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterChangeQtyV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterChangeQty(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterDiscAmDiscountLineV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterDiscAmDiscountLine(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterDiscAmNegativeDiscountLineV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterDiscAmNegativeDiscountLine(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterDiscPrDiscountLineV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterDiscPrDiscountLine(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterDiscPrNegativeDiscountLineV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterDiscPrNegativeDiscountLine(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforePostPOSTransaction(var POSTransaction: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterPostPOSTransaction(var POSTransaction: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterVoidPressed(var POSTransaction: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterVoidPressedExecuted(var POSTransaction: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeVoidLine(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var Handled: Boolean; var HandledErrorText: Text; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterVoidLine(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeMessageBeep(var POSTransaction: Record "LSC POS Transaction"; Message: Text; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeErrorBeep(var POSTransaction: Record "LSC POS Transaction"; Message: Text; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforePosMessage(var POSTransaction: Record "LSC POS Transaction"; Message: Text; var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforePosConfirm(var POSTransaction: Record "LSC POS Transaction"; Message: Text; var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeVoidPrepaymentLine(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterVoidPrepaymentLine(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeVoidPrepayment(var POSTransaction: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterVoidPrepayment(var POSTransaction: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterCommitPaymentLine(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; TenderType: Code[10]; var CardEntry: Record "LSC POS Card Entry"; var NewLine: Record "LSC POS Trans. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterCustomerPressed(var POSTransaction: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeSetCustomer(var POSTransaction: Record "LSC POS Transaction"; var pCustomerNo: Code[20])
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterValidateCustomerTenderV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterValidateCustomerTender(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var CustomerOrCardNo: Code[20])
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterValidateCustomerLineV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterValidateCustomerLine(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var CustomerOrCardNo: Code[20])
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeItemLineV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeItemLine(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; Balance: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeInsertItemLineV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeInsertItemLine(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var CompressEntry: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterInsertItemLineV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterInsertItemLine(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeInsertPaymentLineV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeInsertPaymentLine(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var TenderTypeCode: Code[10]; Balance: decimal; PaymentAmount: Decimal; STATE: Code[10]; var isHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeRunCommandV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeRunCommand(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var POSMenuLine: Record "LSC POS Menu Line"; var isHandled: Boolean; TenderType: Record "LSC Tender Type"; var CusomterOrCardNo: Code[20])
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterRunCommandV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterRunCommand(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var Command: Code[20]; var POSMenuLine: Record "LSC POS Menu Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeOpenDrawerV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeOpenDrawer(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterWaitDrawerClosedV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterWaitDrawerClosed(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeSuspend(var POSTransaction: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterSuspend(var POSTransaction: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterSuspendInsertNewTransaction(var NewPOSTransaction: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeRetSuspendedV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeRetSuspended(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterRetSuspendedV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterRetSuspended(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeRemoveTender(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeTenderDecl(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeValidatePriceCheckV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeValidatePriceCheck(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterValidatePriceCheckPhase2V2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterValidatePriceCheckPhase2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var Price: Decimal; var ItemNo: Code[20]; var Ishandled: Boolean; var LinkedItemsActive: Boolean; var UOMSet: Code[10]; var PriceCheckUnitOfMeasure: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeReturnPriceCheckInfoTxt(var Info: Text; Item: Record Item; Price: Decimal; UOM: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeNegAdjV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeNegAdj(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterSelectCustomerV3 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterSelectCustomerV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterProcessRefundSelectionV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterProcessRefundSelection(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; Balance: decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeInsertNewTransactionV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeInsertNewTransaction(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterInsertNewTransactionV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterInsertNewTransaction(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnCalcPeriodicBeforeRecalc(POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterItemLineV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterItemLine(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeInit(var POSTransaction: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterInit(var POSTransaction: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCheckInfoCodeV2(var POSTransaction: Record "LSC POS Transaction"; var Infocode: Record "LSC Infocode"; Module: Code[10]; var IsHandled: Boolean; var ReturnValue: Boolean; var InfoUtil: Codeunit "LSC POS Infocode Utility")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterCheckInfoCode(var POSTransaction: Record "LSC POS Transaction"; var Infocode: Record "LSC Infocode"; var POSTransLine: Record "LSC POS Trans. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeProcessInfoCode(var POSTransaction: Record "LSC POS Transaction"; var Infocode: Record "LSC Infocode")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterProcessInfoCode(var POSTransaction: Record "LSC POS Transaction"; var Infocode: Record "LSC Infocode")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCardSlipsPrintingConfirmed(var POSTransaction: Record "LSC POS Transaction"; PrintReceiptWasConfirmed: Boolean; var ContinueWithCardSlipPrinting: Boolean; var IsHandled: Boolean)
    begin
    end;

    #region X/Z report integration events

    [IntegrationEvent(false, false)]
    [Obsolete('Moved to "LSC Card Payment Events" codeunit.', '29.0')]
    internal procedure OnBeforeEFTGetXReportPOSConfirm(var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Moved to "LSC Card Payment Events" codeunit.', '29.0')]
    internal procedure OnBeforeEFTGetZReportPOSConfirm(var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforePrintXReport(var POSTransaction: Record "LSC POS Transaction"; var DoCheck: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterPrintXReport(var POSTransaction: Record "LSC POS Transaction"; DoCheck: Boolean; AskUser: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforePrintZReport(var POSTransaction: Record "LSC POS Transaction"; var DoCheck: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterPrintZReport(var POSTransaction: Record "LSC POS Transaction"; DoCheck: Boolean; AskUser: Boolean)
    begin
    end;

    #endregion

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterValidateItemLineV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterValidateItemLine(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var Proceed: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeIncExpLineV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeIncExpLine(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterIncExpLineV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterIncExpLine(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeAskForQuantityV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeAskForQuantity(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var Item: Record Item)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeAskForWeightV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeAskForWeight(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var Item: Record Item)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeAskForCardV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeAskForCard(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var PaymentAmount: Decimal; var Proceed: Boolean; var TenderTypeCode: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterInsertPaymentLineV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterInsertPaymentLine(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var TenderTypeCode: Code[10]; var SkipCommit: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterTenderKeyPressedV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterTenderKeyPressed(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var TenderTypeCode: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterTenderKeyExecutedV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterTenderKeyExecuted(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var TenderTypeCode: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterTenderKeyPressedExV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterTenderKeyPressedEx(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var TenderTypeCode: Code[10]; var TenderAmountText: Text; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeInsertPayment_TenderKeyExecutedExV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeInsertPayment_TenderKeyExecutedEx(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var TenderTypeCode: Code[10]; var TenderAmountText: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterTenderKeyExecutedExV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterTenderKeyExecutedEx(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var TenderTypeCode: Code[10]; var TenderAmountText: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeValidateCardV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeValidateCard(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var TenderTypeCode: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterValidateCardV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterValidateCard(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var TenderTypeCode: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeValidateCustomerV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeValidateCustomer(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var CustomerOrCardNo: Code[20]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeVoidTransaction(var POSTransaction: Record "LSC POS Transaction"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterVoidTransaction(var POSTransaction: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeLogoff(var POSTransaction: Record "LSC POS Transaction"; var SalesType: Record "LSC Sales Type"; var closePos: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterLogoff(var POSTransaction: Record "LSC POS Transaction"; var SalesType: Record "LSC Sales Type"; var closePos: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeCancelV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeCancel(var POSTransaction: Record "LSC POS Transaction"; var CurrInput: Text; var Hard: boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforePurge(var POSTransaction: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeProcessBarcodeV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeProcessBarcode(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnProcessBarcodeV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnProcessBarcode(var POSTransaction: Record "LSC POS Transaction"; var BarcodeMask: Record "LSC Barcode Mask"; var CurrInput: Text; var Proceed: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterProcessBarcodeV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterProcessBarcode(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeChangeUnitOfMeasureV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeChangeUnitOfMeasure(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterChangeUnitOfMeasureV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterChangeUnitOfMeasure(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeCloseFormV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeCloseForm(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeGetContextV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeGetContext(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterGetContextV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterGetContext(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeLoginV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeLogin(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var ReturnValue: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterLoginV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterLogin(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeKeyLockChangedV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeKeyLockChanged(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterKeyLockChangedV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterKeyLockChanged(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeOnTimerV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeOnTimer(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeStaffLogonV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeStaffLogon(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var Staff: Record "LSC Staff"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterStaffLogonV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterStaffLogon(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var Staff: Record "LSC Staff")
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterValidateCustomerV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterValidateCustomer(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var CustomerOrCardNo: Code[20])
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterValidateIncExpLineV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterValidateIncExpLine(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var Proceed: Boolean; var IncExpAccount: Record "LSC Income/Expense Account")
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterValidateChangeQtyV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterValidateChangeQty(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var Proceed: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeValidateChangePriceV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeValidateChangePrice(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var Proceed: Boolean; var ErrorText: Text[250])
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterValidateChangePriceV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterValidateChangePrice(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var Proceed: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterOpenDrawerPressedV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterOpenDrawerPressed(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var RoleID: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use ItemLineOnAfterItemGetV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure ItemLineOnAfterItemGet(var POSTransLine: Record "LSC POS Trans. Line"; var Proceed: Boolean; Item: Record Item; var LastItemNo: Code[20]; var CurrQty: Decimal; var MultiplyWith: Decimal; var WeightInKgsFromScannedDatabar: Decimal; REC: Record "LSC POS Transaction"; var ErrorText: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCheckMemberCard(var PosTransaction: Record "LSC POS Transaction"; var MemberAccountTemp: Record "LSC Member Account" temporary; var MemberContactTemp: Record "LSC Member Contact" temporary; var MembershipCardTemp: Record "LSC Membership Card" temporary; var Handled: boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterCheckMemberCardV2(var PosTransaction: Record "LSC POS Transaction"; var MemberAccountTemp: Record "LSC Member Account" temporary; var MemberContactTemp: Record "LSC Member Contact" temporary; var MembershipCardTemp: Record "LSC Membership Card" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnInsertCouponLineBeforeInsertLine(var PosTransaction: Record "LSC POS Transaction"; var NewLine: Record "LSC Pos Trans. line"; CouponHeader: Record "LSC Coupon Header"; DiscountValue: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterEFTResponseDataSet(var TempPostingExchField: Record "Data Exch. Field" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeVoidCard(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; VoidCardEntry: Record "LSC POS Card Entry"; var CardEntryNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeProcessTransForPostingByState(var POSTrans: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterProcessTransForPostingByState(var POSTrans: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnVoidTransaction(var POSTrans: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeVoidLinePressedEx(var POSTrans: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeSelectCustPressedEx(var pCustNo: Code[20]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeVoidAndCopyTransaction(var Transaction: Record "LSC Transaction Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterValidateQuantity(var NewQuantity: Decimal; var Line: Record "LSC POS Trans. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterCalcTotalsV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterCalcTotals(var Rec: Record "LSC POS Transaction"; var Balance: Decimal; var RealBalance: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterVoidPostedTransaction(var Rec: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeOpenVariantLookup(var tmpValue: Decimal; var PosVariant: Record "Item Variant"; var ItemNo: Code[20])
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterPreAuthPressedV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterPreAuthPressed(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var TenderTypeCode: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterPreAuthExecutedV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterPreAuthExecuted(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var TenderTypeCode: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeIsBlockSaleOnPOSV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeIsBlockSaleOnPOS(IsReturnSale: Boolean; Item: Record Item; var MultiplyWith: Decimal; var FixedQty: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeSelectCustPressed(var CustomerMandatory: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeInsertCopiedTransLine(var newLine: Record "LSC POS Trans. Line"; var pPosTransLineBuffer: Record "LSC POS Trans. Line" temporary; var pSelectionBuffer: Record "LSC POS Trans. Line" temporary; var pTrans: Record "LSC Transaction Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeInsertPosTransLineBuffer(var pPosTransLineBuffer: Record "LSC POS Trans. Line" temporary; var TransSalesEntry: Record "LSC Trans. Sales Entry")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterInsertCopiedTransLine(var newLine: Record "LSC POS Trans. Line"; var pPosTransLineBuffer: Record "LSC POS Trans. Line" temporary; var pSelectionBuffer: Record "LSC POS Trans. Line" temporary; var pTrans: Record "LSC Transaction Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Subscribe to OnStateChangedV2 instead.', '29.0')]
    internal procedure OnStateChanged(var POSTransaction: Record "LSC POS Transaction"; fromState: Text; toState: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnStateChangedV2(var POSTransaction: Record "LSC POS Transaction"; fromState: Enum "LSC POS Transaction State"; toState: Enum "LSC POS Transaction State")
    begin
    end;

    /// <summary>
    /// Raised after the base caption is resolved. Subscribe to supply a translatable caption for extended enum values.
    /// </summary>
    /// <param name="State">The POS transaction state.</param>
    /// <param name="Caption">The caption to display; set this to a Label value for extension states.</param>
    [IntegrationEvent(false, false)]
    internal procedure OnAfterGetTransactionStateCaption(State: Enum "LSC POS Transaction State"; var Caption: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterFinalizePosting(var LastTransaction: Record "LSC Transaction Header"; POSTransPostingStateTmp: Record "LSC POS Trans. Posting State" temporary; StayInPOSOnPost: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use ItemLineOnCheckRetrievedFromReceiptV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]

    internal procedure ItemLineOnCheckRetrievedFromReceipt(POSTransaction: Record "LSC POS Transaction"; var newLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var IsHandled: Boolean; MultiplyWit: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure onAskForDataEntryNo()
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeTransactionTenderedV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeTransactionTendered(var POSTransaction: Record "LSC POS Transaction"; var TenderType: Record "LSC Tender Type"; var VoidInProcess: Boolean; var Balance: Decimal; var TmpAmount: Decimal; var RoundedValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnValidateDataEntryInputExpirationDate(var DataEntryBalance: Decimal; var ExpirationDate: Date; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCopyTransaction(var Transaction: Record "LSC Transaction Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeSetFunctionModeSalesPressedV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeSetFunctionModeSalesPressed(POSFuncProfile: Record "LSC POS Func. Profile"; POSTransaction: Record "LSC POS Transaction"; Keyed: Boolean; var CurrInput: Text; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeClearDiscOfferVoidLinePressedV2(var POSTransLine: Record "LSC POS Trans. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeProcessItemPointOfferOnClosePanel(var TmpSelectedItemPointLine: Record "LSC Periodic Discount Line" temporary; var pCurrLine: Record "LSC POS Trans. Line"; var NewLine: Record "LSC POS Trans. Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeAskForPriceV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeAskForPrice(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var Item: Record Item)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterAskForPriceV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterAskForPrice(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var NewPOSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var Item: Record Item)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforePrintSlipCopy(var TransactionHeader: Record "LSC Transaction Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterPrintSlipCopy(var TransactionHeader: Record "LSC Transaction Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeProcessCustomer(var POSTransaction: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeOpenNumericKeyboard(var Caption: Text; var KeybType: Integer; var DefaultValue: Text; var TriggerNo: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeEnterTenderTypeAmountV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeEnterTenderTypeAmount(var PaymentAmount: Decimal; StoreNo: Code[10]; TenderTypeCode: Code[10]; Balance: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeShowDrawerOpenWarning(var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnInfocodeDisplayNumpadV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnInfocodeDisplayNumpad(var Infocode: Record "LSC Infocode"; var Input: Text; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterValidatePriceCheckV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterValidatePriceCheck(var Description: Text; ItemDescription: Text; PriceCheckUnitOfMeasure: Code[10]; Qty: Decimal; PriceCheckPrice: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnValidatePriceCheckBeforeTransPerDiscDeleteV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnValidatePriceCheckBeforeTransPerDiscDelete(TmpLine: Record "LSC POS Trans. Line"; TransPerDisc: Record "LSC POS Trans. Per. Disc. Type"; var InfoTextDescription1: Text; var InfoTextDescription2: Text; var TmpDiscPrice: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeValidateTenderInTenderKeyPressed(var ErrorTextIfNotProceed: Text; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnVoidLineV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnVoidLine(var POSTransLine: Record "LSC POS Trans. Line"; var IsHandled: Boolean; var TenderType: Record "LSC Tender Type"; StoreSetup: Record "LSC Store"; var REC: Record "LSC POS Transaction"; var CardEntry: Record "LSC POS Card Entry"; var CustomerOrCardNo: Code[20]; var ReadFromMSR: Boolean; var ChangeTender: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterVoidMemberLineProcessed(var POSTransLine: Record "LSC POS Trans. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnTenderKeyPressedEx_OnBeforeCheckPrinterActiveV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnTenderKeyPressedEx_OnBeforeCheckPrinterActive(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var TenderTypeCode: Code[10]; var TenderAmountText: Text; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnInit_OnAfterGetPOSTransactionV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnInit_OnAfterGetPOSTransaction(var POSTransaction: Record "LSC POS Transaction"; CurrTableNo: Integer; CurrTableDescr: text; CurrDinResNo: code[20])
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnValidatePricePermissionItem(var POSTransLine: Record "LSC POS Trans. Line"; var Store: Record "LSC Store"; var IsHandled: Boolean; Price: Decimal; ItemNo: Code[20])
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnOkNewInput(FunctionSetup: Record "LSC POS Command"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnGetOrderPressedAfterInfoTextDescriptionV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnGetOrderPressedAfterInfoTextDescription(var CurrInput: Text; var POSTransaction: Record "LSC POS Transaction"; var DocType: Enum "Sales Document Type"; var OrderNo: Code[20])
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeNewLineInsertTextLinkPressed(var POSTransLine: Record "LSC POS Trans. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnInfocodeDisplayAlphabeticPadV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnInfocodeDisplayAlphabeticPad(var Info: Record "LSC Infocode"; var CurrInput: Text; var DefaultValue: Text; var LineRec: Record "LSC POS Trans. Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnPanelOKEditMemberContactOK(var POSTransaction: Record "LSC POS Transaction"; var MemberCardNo: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeExitWhenResultNotOk(var Payload: Text; var InputValue: Text; var ResultOK: Boolean; var KeyboardTriggerToProcess: Integer; var IsHandled: Boolean; var Rec: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterOpenDrawerPressedEx(RoleId: Code[10]; TrainingActive: Boolean; var TransactionHdr: Record "LSC Transaction Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeSetFunctionModeGetNextInQueuePressed(POSFuncProfile: Record "LSC POS Func. Profile"; POSTransaction: Record "LSC POS Transaction"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeSetFunctionModeRefundPressed(POSFuncProfile: Record "LSC POS Func. Profile"; POSTransaction: Record "LSC POS Transaction"; Keyed: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeSetFunctionModeUseTransaction(POSFuncProfile: Record "LSC POS Func. Profile"; POSTransaction: Record "LSC POS Transaction"; NewTrans: Code[20]; UpdDisp: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeValidateSalesPerson(POSFuncProfile: Record "LSC POS Func. Profile"; POSTransaction: Record "LSC POS Transaction"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterValidateSalesPersonStaffStoreV2(var Staff: Record "LSC Staff")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeProcessPostingByState2(var POSTransaction: Record "LSC POS Transaction"; var POSTransPostingStateTemp: Record "LSC POS Trans. Posting State" temporary; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeSetFunctionModeInit(var PosFuncProfile: Record "LSC POS Func. Profile"; var POSTransaction: Record "LSC POS Transaction"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterProcessSalesPersonV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterProcessSalesPerson(POSFuncProfile: Record "LSC POS Func. Profile"; POSTransaction: Record "LSC POS Transaction"; var CurrInput: Text)
    begin
    end;

    [IntegrationEvent(true, false)]
    [Obsolete('Use OnBeforeSetTrackingV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeSetTracking(var POSTrans: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var ItemPhase: Integer; var SerialTracking: Boolean; var LotTracking: Boolean; var SerialNo: Code[50]; var LotNo: Code[50]; var PreSetSerialLotNo: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure SuspendTransWithSalesTypeOnBeforeDeleteRecord(var POSTrans: Record "LSC POS Transaction"; SalesType: Record "LSC Sales Type"; var SendPOSTransSuccess: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure SuspendTransWithSalesTypeOnAfterPrepaymentLines(SlipNo: Code[20]; PaymentSlip: Code[20]; var TSSend: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeEFTCheckLastTrans(var pForce: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnMakeRepayTransBeforePosConfirm(SalesType: Record "LSC Sales Type"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeProcessCouponV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeProcessCoupon(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var ScannedDatabar: Text[100]; var CouponCodeNextItem: Code[22]; var IsHandled: boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterDescriptionValidateVariant(PosFuncProfile: Record "LSC POS Func. Profile"; var POSTransLine: Record "LSC POS Trans. Line"; PosVariant: Record "Item Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterValidateVariant(PosFuncProfile: Record "LSC POS Func. Profile"; POSTransaction: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeValidateLotNo(NewLine: Record "LSC POS Trans. Line"; var IsHandled: Boolean; var ReturnValue: Boolean; SerialNo: Code[50]; LotNo: Code[50]; var ErrorText: Text[250])
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeTDCommandPressed(var POSTransaction: Record "LSC POS Transaction"; EndOfDay: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeMarkPressed(POSTransaction: Record "LSC POS Transaction"; POSTransLine: Record "LSC POS Trans. Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterProcessItemPhaseZero(Item: Record Item; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeAskForSuggestedQtyItemPhase2V3 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeAskForSuggestedQtyItemPhase2v2(var SuggestedQty: Decimal; var PosTransLine: Record "LSC POS Trans. Line"; var MultiplyWith: Decimal; Item: Record Item)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnInitInsertItemLine(PosTrans: Record "LSC POS Transaction"; PosTransLine: Record "LSC POS Trans. Line"; Customer: Record Customer; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforePrintLastSlipCopy(TransHeader: Record "LSC Transaction Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeSuspendHospSalesTypeCheckReturnsError(POSTransaction: Record "LSC POS Transaction"; var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeSelectCustPressedViewCustomerEx(var CustomerMandatory: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterFloat(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterUpdateMemberContextV2(var POSTransaction: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnValidatePriceCheckOnBeforePerDiscLineFilterByType(var PeriodicDiscountLineRec: Record "LSC Periodic Discount Line"; var Step: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnValidatePriceCheckOnBeforePerDiscLineFilterByNo(var PeriodicDiscountLineRec: Record "LSC Periodic Discount Line"; Item: Record Item; var Step: Integer; var LineFound: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnFindActiveOfferInStoreOnBeforeAddQtyDiscV2(var PeriodicDiscountLines: Record "LSC Periodic Discount Line"; var PeriodicDiscount: Record "LSC Periodic Discount"; var TmpLine: Record "LSC POS Trans. Line"; var rboPriceUtil: Codeunit "LSC Retail Price Utils"; var found: Boolean; Store: Record "LSC Store"; Item: Record Item)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnFindActiveOfferInStoreOnBeforeCustomerDiscGroupFilter(var PeriodicDiscount: Record "LSC Periodic Discount"; var POSTransaction: Record "LSC POS Transaction"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeUnmarkSelectedLines(var POSTransaction: Record "LSC POS Transaction"; var SelectedPOSTransLine: Record "LSC POS Trans. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeProcessSelectedLines(var POSTransaction: Record "LSC POS Transaction"; var SelectedPOSTransLine: Record "LSC POS Trans. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforevoidLinePressed(var POSTransaction: Record "LSC POS Transaction"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeVoidPressed(var POSTransaction: Record "LSC POS Transaction"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeGetOrder(var LSCPosTransaction: Record "LSC POS Transaction"; DocType: Enum "Sales Document Type"; DocNumber: Code[20])
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterGetRecord(var LSCPosTransaction: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeAskForCustomer(var CardEntry: Record "LSC POS Card Entry"; var LSCPosTransaction: Record "LSC POS Transaction"; var PosTerminal: Record "LSC POS Terminal")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCheckScaleDevice(var LSCPosTransaction: Record "LSC POS Transaction"; var Item: Record Item; var LinePriceGroup: Code[10]; var LineSalesType: Code[20]; var IsHandled: boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterIsCouponValid(PosTransaction: Record "LSC POS Transaction"; POSTransLine: Record "LSC POS Trans. Line"; CouponHeader: Record "LSC Coupon Header"; var ErrorMsg: Text[250]; var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeUpdateGlobalMemberInformation(var PosTransaction: Record "LSC POS Transaction"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeUpdatePosInfoTextsAndAfterPOSTransCommit(PosTransaction: Record "LSC POS Transaction"; var ContinueProcessing: Boolean; POSTransPostingStateTmp: Record "LSC POS Trans. Posting State" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnProcessTransactionBeforePostingAfterUpdatePosInfoTexts(PosTransaction: Record "LSC POS Transaction"; var ContinueProcessing: Boolean; POSTransPostingStateTmp: Record "LSC POS Trans. Posting State" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforePrintSuspendSlip(var PosTransaction: Record "LSC POS Transaction"; var GrossAmount: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeAssigningSalesStaff(POSTransaction: Record "LSC POS Transaction"; PosFuncProfile: Record "LSC POS Func. Profile"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure ClearPOSTransactionOnBeforeModify(var POSTransaction: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeSuspendPrinting(SalesType: Record "LSC Sales Type"; var POSTransaction: Record "LSC POS Transaction"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnSuspendNotConfirmedBeforeConfirm(var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeExitProcessLookupResultKeyValueEmpty(LookupID: Text; var MenuLine: Record "LSC POS Menu Line")
    begin
    end;

    [Obsolete('Use OnAfterValidateItemNoInPhaseZeroV2 instead.', '29.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnAfterValidateItemNoInPhaseZero(POSTransaction: Record "LSC POS Transaction"; var IsHandled: Boolean; Scanned: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterValidateItemNoInPhaseZeroV2(var POSTransaction: Record "LSC POS Transaction"; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeValidateTrackingOnTotal(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterViewCustomerEx(CustomerOk: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeEmailOrPrintV2(POSHardwareProfile: Record "LSC POS Hardware Profile"; POSTerminal: Record "LSC POS Terminal"; LastTransaction: Record "LSC Transaction Header"; var POSTransPostingStateTmp: Record "LSC POS Trans. Posting State" temporary; var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeCustomerOrderPaymentV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeCustomerOrderPayment(var POSTransaction: Record "LSC POS Transaction"; POSTransLine: Record "LSC POS Trans. Line"; var CustomerOrderLine_Temp: Record "LSC Customer Order Line" temporary; var AddExtraPaymentToCO: Option; var CollectingOrder: Boolean; var VendorSourcing: Boolean; var PrepayCustomerOrder: Boolean; var InfoTextDescription: Text; var InfoTextDescription2: Text; var CORemainingAmount: Decimal; var ReturnValue: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterClearPOSTransaction(POSTransaction: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCheckTracking(var SerialTracking: Boolean; var LotTracking: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeSetCOPaymentAmtOnTenderKeyPressedExV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeSetCOPaymentAmtOnTenderKeyPressedEx(var POSTransaction: Record "LSC POS Transaction"; var CustomerOrderHeader_Temp: Record "LSC Customer Order Header" temporary; var CustomerOrderLine_Temp: Record "LSC Customer Order Line" temporary; var PaymentAmount: Decimal; var PrepayCustomerOrder: Boolean; var COWasCreated: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure COScanned(CurrInput: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure WishListScanned(CurrInput: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnValidatePriceCheckOnAfterSetMaxNoOfSteps(var MaxNoOfSteps: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnValidatePriceCheckOnAfterCalcDiscPriceV2 instead. Replace PeriodicDiscountLine Discount Percentage by the PeriodicDiscountLine full record', '27.0')]
    internal procedure OnValidatePriceCheckOnAfterCalcDiscPrice(TmpLine: Record "LSC POS Trans. Line"; PosFuncProfile: Record "LSC POS Func. Profile"; DiscPct: Decimal; var TmpDiscPrice: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnValidatePriceCheckOnAfterCalcDiscPriceV2(TmpLine: Record "LSC POS Trans. Line"; PosFuncProfile: Record "LSC POS Func. Profile"; var PeriodicDiscountLine: Record "LSC Periodic Discount Line"; var TmpDiscPrice: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeSelectDefaultMenuInCancelPressed(var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeExchangeLookup(var ExchangeTransaction: Record "LSC Transaction Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Replaced with OnBeforeExchangeProcessLookupResultV2.', '28.0')]
    internal procedure OnBeforeExchangeProcessLookupResult(var REC: Record "LSC POS Transaction"; var POSRefundMgt: Codeunit "LSC POS Refund Mgt."; var stateTxt: Code[30]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeExchangeProcessLookupResultV3 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeExchangeProcessLookupResultV2(var REC: Record "LSC POS Transaction"; POSRefundMgt: Interface "LSC IRefundManagement"; var stateTxt: Code[30]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeTotDiscPrPressed(var POSTransaction: Record "LSC POS Transaction"; var Value: Text[30]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeTotalPressed(var POSTransaction: Record "LSC POS Transaction"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeInsertTotalBenefitsLineV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeInsertTotalBenefitsLine(var POSTransaction: Record "LSC POS Transaction"; var TransBenefitCollectBuffer: Record "LSC Trans. Disc. Benefit Entry" temporary; var MultiplyWith: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeTotalCheckExchangeTransaction(var POSTransaction: Record "LSC POS Transaction"; var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeValidateCRLines(pPosTransLineBuffer: Record "LSC POS Trans. Line" temporary; var SkipThis: Boolean; var pErrorText: Text[250])
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure PosTransactionOnAfterVoidTransaction(var Line: Record "LSC POS Trans. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Replaced with OnProcessSuspensionByState_SecErrorCheckingV2.', '28.0')]
    internal procedure OnProcessSuspensionByState_SecErrorChecking(PosTransaction: Record "LSC POS Transaction"; var Cancel: Boolean; ErrorText: Text[250])
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnProcessSuspensionByState_SecErrorCheckingV2(PosTransaction: Record "LSC POS Transaction"; var Cancel: Boolean; var ErrorText: Text[250])
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeProcessScannerFunctionCode(FunctionSetup: Record "LSC POS Command"; var IsHandled: Boolean; var Found: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterValidateDisc(var LineRec: Record "LSC POS Trans. Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeLookupCall(var LookupSetup: Record "LSC POS Lookup"; var PosTransLine: Record "LSC POS Trans. Line"; MgrKey: Boolean; CustomerNo: Code[20]; ExecuteCommand: Boolean; FormID: Code[20]; "Filter": Code[29]; var LookupRecRef: RecordRef; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeGetLookupResult(LookupID: Text; var Command: Code[20]; var KeyValue: Code[30]; var Execute: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnLookupResultVoidTR(var Command: Code[20]; var keyValue: Code[30]; var LookupRecID: RecordID; var IsHandled: Boolean; var IsExit: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnLookupResultOtherCommand(var Command: Code[20]; var keyValue: Code[30]; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeFindTenderTypeTable(POSTransaction: Record "LSC POS Transaction"; var TenderTypeTable: Record "LSC Tender Type Setup"; CouponHeader: Record "LSC Coupon Header");
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterFindCouponTenderType_OnProcessCoupon(TenderTypeTable: Record "LSC Tender Type Setup"; CurrInput: Text; var CouponTenderType: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAccNoCheckOnIncExpPressed(var AccNo: Code[20]; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeMakeRepayTransModifyRec(var Rec: Record "LSC POS Transaction");
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeNegAdjPressedStartNewTrans(var Rec: Record "LSC POS Transaction");
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterRecFound(var Rec: Record "LSC POS Transaction");
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeMemberTender(var MemberContactTEMP: Record "LSC Member Contact" temporary; var TenderType: Record "LSC Tender Type"; var Rec: Record "LSC POS Transaction");
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeRefundPressedStartNewTrans(var Rec: Record "LSC POS Transaction");
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeSalePressedStartNewTrans(var Rec: Record "LSC POS Transaction");
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterSalePressedStartNewTransV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterSalePressedStartNewTrans(POSFuncProfile: Record "LSC POS Func. Profile"; var POSTransaction: Record "LSC POS Transaction"; Keyed: Boolean; var CurrInput: Text; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeTotDiscAmPressed(var Value: Text[30]; var TotAmount: Boolean; var InfocodeCheck: Boolean; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeProcess_CHSALESTYPE_TRANS(POSTransaction: Record "LSC POS Transaction"; var SalesTypeIn: Code[20]; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnTotDiscPrPressed_OnAfterEvaluateInput(var LineRec: Record "LSC POS Trans. Line"; Dec: Decimal; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeCheckPointBalanceV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeCheckPointBalance(var Rec: Record "LSC POS Transaction"; var LineRec: Record "LSC POS Trans. Line"; var CurrInput: Text; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeAskConfirmationOnValidateCustomerV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeAskConfirmationOnValidateCustomer(CustomerNo: code[20]; var CustConfirmOk: Boolean; var AskConfirmation: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeFilterRecOnInit(var FilterFrom: Code[20]; var FilterTo: Code[20]);
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeKeyboardTriggerProcess(KeyboardTriggerToProcess: Integer; InputValue: Text; var NumPadTrigger: Enum "LSC POS Trans. Numpad Trigger");
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterSetQuantityAndPrice(var ItemQty: Decimal; var OrgPrice: Decimal);
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterAdjustAmountV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterAdjustAmount(TenderType: Record "LSC Tender Type"; PosTransaction: Record "LSC POS Transaction"; var PaymentAmount: Decimal);
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterAdjustAmountV2(TenderType: Record "LSC Tender Type"; PosTransaction: Record "LSC POS Transaction"; var TransactionContext: Record "LSC POS Transaction Context");
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnProcessLookupResult_KeyValueEmpty(var NewLine: Record "LSC POS Trans. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Replaced with OnInit_OnBeforeTransDiscLoadV2.', '27.1')]
    internal procedure OnInit_OnBeforeTransDiscLoad(REC: Record "LSC POS Transaction"; STATE: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnInit_OnBeforeTransDiscLoadV3 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnInit_OnBeforeTransDiscLoadV2(var REC: Record "LSC POS Transaction"; STATE: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnInit_OnBeforeTransDiscLoadV3(var REC: Record "LSC POS Transaction"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterUpdateInputDevicesState(pFunctionSetup: Record "LSC POS Command"; pUsePostActions: Boolean; REC: Record "LSC POS Transaction"; STATE: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnProcessFuelMessageV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnProcessFuelMessage(var PosTransLine: Record "LSC POS Trans. Line"; var PosTransaction: Record "LSC POS Transaction"; var retval: Integer; var CurrInput: Text; var CommandRetVal: Boolean; var KeyboardPrice: Decimal; var OverridePrice: Decimal; var MultiplyWith: Decimal);
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnProcessFuelMessageV2(var PosTransLine: Record "LSC POS Trans. Line"; var PosTransaction: Record "LSC POS Transaction"; var retval: Integer; var TransactionContext: Record "LSC POS Transaction Context");
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnProcessOtherInfoTrigger(SubInfo: record "LSC Information Subcode"; Info: Record "LSC Infocode"; var POSTr: record "LSC POS Transaction"; POSTerminal: Record "LSC POS Terminal"; CurrInput: Text; var isHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeIsProcessReceiptBarcode(var Handled: Boolean; CurrInput: Text; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeSalesPrintingEnabledCheck(var POSPrintUtility: Codeunit "LSC POS Print Utility"; LastTransaction: Record "LSC Transaction Header"; var Phase: Integer; var POSTransPostingStateTmp: Record "LSC POS Trans. Posting State"; POSHardwareProfile: Record "LSC POS Hardware Profile"; POSTerminal: Record "LSC POS Terminal"; var PrintingEnabled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeEmailingInputOrPrint(var POSPrintUtility: Codeunit "LSC POS Print Utility"; LastTransaction: Record "LSC Transaction Header"; var Phase: Integer; var POSTransPostingStateTmp: Record "LSC POS Trans. Posting State"; POSHardwareProfile: Record "LSC POS Hardware Profile"; POSTerminal: Record "LSC POS Terminal"; var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnTotalPressed_OnBeforeCheckEmptyLine(var REC: Record "LSC POS Transaction"; var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnInit_OnAfterTenderDeclOpenOnADiffPOS(var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterSetFunctionMode(var FunctionSetup: Record "LSC POS Command")
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeInsertLineInsertPaymentLineV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeInsertLineInsertPaymentLine(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var TenderTypeCode: Code[10]; Balance: decimal; PaymentAmount: Decimal; STATE: Code[10]; var isHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeUpdate_POSTrLine_CHSALESTYPE_TRANS(POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var SalesTypeIn: Code[20])
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeUpdate_DealHeaderPOSTrLine_CHSALESTYPE_TRANS(POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var SalesTypeIn: Code[20])
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeChangeSalesType(var SalesTypeIn: Code[20]; var Command: Enum "LSC POS Command"; var POSTransaction: Record "LSC POS Transaction"; var RecSalesType: Code[20]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterPOSInit(POSTerminal: Record "LSC POS Terminal")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnTenderKeyPressedEx_OnBeforeCheckRecStoreNo(var TenderType: Record "LSC Tender Type")
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnSelectTenderTypeV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnSelectTenderType(var TenderType: Record "LSC Tender Type"; var PaymentAmt: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnProcessCustomKeyboardTriggerV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnProcessCustomKeyboardTrigger(KeyboardTrigger: Integer; InputValue: Text; var CurrInput: Text; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Replaced with OnBeforePOSCommandCaseProcessedV2.', '27.0')]
    internal procedure OnBeforePOSCommandCaseProcessed(POSTrans: Record "LSC POS Transaction"; POSTransLine: Record "LSC POS Trans. Line"; CurrInput: Text; POSSESSION: Codeunit "LSC POS Session"; STATE: Enum "LSC POS Transaction State"; Command: Code[20]; var Processed: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforePOSCommandCaseProcessedV3 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforePOSCommandCaseProcessedV2(POSTrans: Record "LSC POS Transaction"; POSTransLine: Record "LSC POS Trans. Line"; CurrInput: Text; PosSession: Interface "LSC IPOSSession"; STATE: Enum "LSC POS Transaction State"; Command: Code[20]; var Processed: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforePOSCommandCaseProcessedV3(POSTrans: Record "LSC POS Transaction"; POSTransLine: Record "LSC POS Trans. Line"; PosSession: Codeunit "LSC POS Session"; Command: Code[20]; var Processed: Boolean; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(true, false)]
    [Obsolete('Use OnBeforeAssignPaymentLineV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeAssignPaymentLine(TenderType: Record "LSC Tender Type"; var NewLine: Record "LSC POS Trans. Line"; REC: Record "LSC POS Transaction"; StoreSetup: Record "LSC Store"; MultiplyWith: Decimal; var LineRec: Record "LSC POS Trans. Line"; var InfoTextDescription: Text; var InfoTextDescription2: Text)
    begin
    end;

    [Obsolete('Use OnBeforeAssignPaymentLine in "LSC Payment Events" instead.', '29.0')]
    [IntegrationEvent(true, false)]
    internal procedure OnBeforeAssignPaymentLineV2(TenderType: Record "LSC Tender Type"; var NewLine: Record "LSC POS Trans. Line"; REC: Record "LSC POS Transaction"; StoreSetup: Record "LSC Store"; var LineRec: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(true, false)]
    internal procedure OnAfterPOSCommandCaseProcessedV2(PosCommand: Enum "LSC POS Command"; MenuLine: Record "LSC POS Menu Line"; var TenderType: Record "LSC Tender Type"; StoreSetup: Record "LSC Store"; var Balance: Decimal; var REC: Record "LSC POS Transaction"; var Currency: Record Currency; var CardEntry: Record "LSC POS Card Entry"; var CustomerOrCardNo: Code[20]; var ReadFromMSR: Boolean; var ChangeTender: Boolean; var TrainingActive: Boolean; STATE: Enum "LSC POS Transaction State"; var PaymentAmount: Decimal; var CurrInput: Text; var gInsertTmpPayment: Boolean; var Processed: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Moved to "LSC Payment Events"', '28.0')]
    internal procedure OnBeforeAssignTenderCardTypeDescription(var NewLine: Record "LSC POS Trans. Line"; CardEntry: Record "LSC POS Card Entry"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterPurge()
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterPurgeOldTransactions()
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCheckTransactionLines(ReceiptNo: Code[20])
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCheckInfoCodeInputRequired(Info: Record "LSC Infocode"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeProcessRefundSelection(REC: Record "LSC POS Transaction"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeProcessRefundSelection2(REC: Record "LSC POS Transaction"; RefundTransaction: Record "LSC Transaction Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeTestVoidCardEntryProcessRefundSelection(var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure GXLOnZReportSuspendProcessOnAfterVoidSuspendedTrans(POSTransaction: Record "LSC POS Transaction"; TerminalNo: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeSetWebPrintingOfEmailReceiptFromTransOnClose(var TmpTrans: Record "LSC Transaction Header" temporary; var PrintUtil: Codeunit "LSC POS Print Utility")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnProcInfocodeBeforeDisplayCase(Info: Record "LSC Infocode"; Requested: Enum "LSC POS Trans. Request Infoc."; InfocodeOnHeader: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeProcessInfoCodeInValidateInfocode(Infocode: Record "LSC Infocode"; Requested: Enum "LSC POS Trans. Request Infoc."; InfocodeOnHeader: Boolean; OneSubcode: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeHandleSalesPersonMode(var REC: Record "LSC POS Transaction"; PosFuncProfile: Record "LSC POS Func. Profile"; PosCommand: Enum "LSC POS Command"; var IsHandled: boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterTransactionTenderedV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterTransactionTendered(var RealBalance: Decimal; var InfoTextDescription2: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterTransactionTendered2(var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeCheckPermissionItemOnDiscAmPressedV2 instead. BOUTils parameter removed as it has public access', '27.0')]
    internal procedure OnBeforeCheckPermissionItemOnDiscAmPressed(LineRec: Record "LSC POS Trans. Line"; OldAmount: Decimal; AmDec: Decimal; var InfoTextDescription: Text; AmountToDisc: Decimal; var IsHandled: Boolean; var ExitProcedure: Boolean)
    begin
    end;

    [IntegrationEvent(true, false)]
    [Obsolete('Use OnBeforeCheckQuantityNegativeOnChangeQtyPressedV2 instead. BOUTils parameter removed as it has public access', '27.0')]
    internal procedure OnBeforeCheckQuantityNegativeOnChangeQtyPressed(var Item: Record Item; LineRec: Record "LSC POS Trans. Line"; Dec: Decimal; var BOUtils: Codeunit "LSC BO Utils"; REC: Record "LSC POS Transaction"; StoreSetup: Record "LSC Store"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(true, false)]
    internal procedure OnBeforeCheckQuantityNegativeOnChangeQtyPressedV2(var Item: Record Item; LineRec: Record "LSC POS Trans. Line"; Dec: Decimal; REC: Record "LSC POS Transaction"; StoreSetup: Record "LSC Store"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(true, false)]
    internal procedure OnBeforeValidateInfocodeOnProcessInfoCodeInputV2(Requested: Enum "LSC POS Trans. Request Infoc."; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforePostTransactionOnVoidTransaction(var PrintTransaction: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeVoidingPaymentOnVoidSingleLine(var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterSerialNoIsValidCheck(var IsHandled: Boolean; var ErrorText: Text[250]; var AllowOverride: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Moved to "LSC Card Payment Events" codeunit.', '29.0')]
    internal procedure OnBeforeSettingPreAuthorizationAmount(
        POSCommand: Enum "LSC POS Command"; TransactionLine: Record "LSC POS Trans. Line"; CardEntry: Record "LSC POS Card Entry"; Balance: Decimal;
        REC: Record "LSC POS Transaction"; var PreAuthAmount: Decimal; var DisplayNumPadForAmount: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Will be obsoleted when the legacy EFT functionality will be removed. Use OnBeforePreAuthFinalizeAdjustment instead in "LSC Card Payment Events" codeunit.', '29.0')]
    internal procedure OnBeforeSettingPreAuthFinalizationAmount(POSCommand: Enum "LSC POS Command"; CardEntry: Record "LSC POS Card Entry"; Balance: Decimal;
                                                      REC: Record "LSC POS Transaction"; var PreAuthAmount: Decimal; var DisplayConfirmation: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Will be obsoleted when the legacy EFT functionality will be removed. Use OnBeforePreAuthFinalizeAdjustment instead in "LSC Card Payment Events" codeunit.', '29.0')]
    internal procedure OnBeforePreAuthFinalizeAdjustment(POSCommand: Enum "LSC POS Command"; CardEntry: Record "LSC POS Card Entry"; Balance: Decimal;
                                                         REC: Record "LSC POS Transaction"; var DisplayConfirmation: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeStoreOrderLimitOnPostingOrOnSuspending(ReceiptNo: Code[20]; var OrderLimit: Decimal; OnPosting: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeDealPressed(DealCode: Code[20]; var POSTransaction: Record "LSC POS Transaction"; var DealPOSTransLine: Record "LSC POS trans. Line"; var Deal: Record "LSC Offer"; var DealLinesTmp: Record "LSC Offer Line" temporary; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterInputMemberCard(var CardNo: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterAskForLotNo(var Rec: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeProcessExternalCommand(var POSMenuLineIn: Record "LSC POS Menu Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCalculateItemInventory(var ItemInventory: Decimal; var ItemRec: Record Item; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeOpenNumericKeyboardShippingCharge(var CustomerOrderHeader_Temp: Record "LSC Customer Order Header" temporary; var CustomerOrderLine_Temp: Record "LSC Customer Order Line" temporary; var CustomerOrderDiscountLine_Temp: Record "LSC CO Discount Line" temporary; var IsHandled: Boolean)
    begin
    end;

    #region Token Storage Events
#pragma warning disable AL0432

    /// <summary>
    /// Note: If IsHandled is returned as false, the token that is created by the POS will be of type = Purchase, Initiator = CardHolder
    /// </summary>
    [IntegrationEvent(false, false)]
    internal procedure OnBeforeGetTokenValuesForCreateToken(var Token: Record "LSC Token"; var REC: Record "LSC POS Transaction"; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Note: PosCommand is always set to CardOnFile for any type of "purchase" operation i.e. void, return, sale, etc. Look at the PosTransaction values if you need to know what type ofsale is being performed.
    /// </summary>
    [IntegrationEvent(false, false)]
    [Obsolete('Moved to "LSC Card Payment Events" codeunit.', '29.0')]
    internal procedure OnBeforeCheckingMemberCardNoInValidateCardOnFile(PosCommand: Enum "LSC POS Command"; PosTransaction: Record "LSC POS Transaction"; var IsHandled: Boolean; var ValidationResult: Boolean; var ErrorReason: Text)
    begin
    end;

    /// <summary>
    /// Note: PosCommand is always set to CardOnFile for any type of "purchase" operation i.e. void, return, sale, etc. Look at the PosTransaction values if you need to know what type ofsale is being performed.
    /// </summary>
    [IntegrationEvent(false, false)]
    [Obsolete('Moved to "LSC Card Payment Events" codeunit.', '29.0')]
    internal procedure OnBeforeValidateCardOnFile(PosCommand: Enum "LSC POS Command"; PosTransaction: Record "LSC POS Transaction"; var IsHandled: Boolean; var ValidationResult: Boolean; var ErrorReason: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCreatingTokenInSendPaymentTokenToStorageV2(PosTransaction: Record "LSC POS Transaction"; var Token: Record "LSC Token"; var IsHandled: Boolean);
    begin
    end;

    /// <summary>
    /// If the information about the token connection (TokenContractId and the TokenContractType) should be changed before sending the token to the storage it needs to be done here.
    /// Note: that the "LSC POS Transaction" record id cannot be used as the transaction will be moved to "LSC Transaction Header" once posted and the "LSC POS Transaction" RecordId value will be unusable
    /// </summary>
    [IntegrationEvent(false, false)]
    internal procedure OnBeforeSendingPaymentTokenToStorage(var IsHandled: Boolean; CardEntry: Record "LSC POS Card Entry";
                        var TempToken: Record "LSC Token" temporary; var TokenContractId: RecordId; var TokenContractType: Enum "LSC Token Contract Type";
                        PosTransaction: Record "LSC POS Transaction");
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterSendingPaymentTokenToStorage(CardEntry: Record "LSC POS Card Entry"; var TempToken: Record "LSC Token" temporary;
                                       PosTransaction: Record "LSC POS Transaction";
                                       Result: Boolean; ResponseCode: Code[30]; ErrorText: Text);
    begin
    end;

    /// <summary>
    /// If the information about the token connection (TokenContractId and the TokenContractType) should be changed before retrieving the token from the storage it needs to be done here.
    /// </summary>
    [IntegrationEvent(false, false)]
    internal procedure OnBeforeGetPaymentTokenFromStorage(var IsHandled: Boolean; TokenType: Enum "LSC Token Type"; var TokenContractId: RecordId; var TokenContractType: Enum "LSC Token Contract Type";
                        PosTransaction: Record "LSC POS Transaction");
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterGetPaymentTokenFromStorage(var TempToken: Record "LSC Token" temporary; var Result: Boolean; var ResponseCode: Code[30]; var ErrorText: Text; TokenType: Enum "LSC Token Type"; PosTransaction: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeSelectTokenToUseForPayment(var IsHandled: Boolean; var TempToken: Record "LSC Token" temporary; TokenType: Enum "LSC Token Type"; MemberCard: Record "LSC Membership Card"; PosTransaction: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterSelectTokenToUseForPayment(var TempToken: Record "LSC Token" temporary; TokenType: Enum "LSC Token Type"; MemberCard: Record "LSC Membership Card"; PosTransaction: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterAddCardToFileExecutedV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterAddCardToFileExecuted(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterAddCardPressedV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterAddCardPressed(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterCardOnFilePressedV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterCardOnFilePressed(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var TenderTypeCode: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterCardOnFileExecutedV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterCardOnFileExecuted(POSTransaction: Record "LSC POS Transaction"; POSTransLine: Record "LSC POS Trans. Line"; CurrInput: Text; TenderTypeCode: Code[10])
    begin
    end;
#pragma warning restore AL0432
    #endregion

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeBalanceCheckingReturnsError(POSTransaction: Record "LSC POS Transaction"; SalesTypeCode: Code[20]; Balance: Decimal; GrossAmt: Decimal; LineDiscAmt: Decimal; PaymentAmt: Decimal; InputOrderLimit: Decimal; OnPosting: Boolean; var IsHandled: boolean; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterStartNewTransactionSalePressed(Keyed: Boolean; var REC: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnMultiplyQtyAfterMultiplyWithCalcV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnMultiplyQtyAfterMultiplyWithCalc(var POSTransaction: Record "LSC POS Transaction"; var MultiplyWith: Decimal; var MutiplyValue: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeTotalGetRecommendation(REC: Record "LSC POS Transaction"; POSMenuLine: Record "LSC POS Menu Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnGetOutstandingBalance(REC: Record "LSC POS Transaction"; var ReturnValue: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeZReportSuspendProcess(Store: Record "LSC Store"; var NoSuspPOSTransactionsVoided: Integer; var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeCheckMemberCard_POSTransactionV3 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeCheckMemberCard_POSTransaction(var CurrInput: Text; IsHandled: Boolean; var ReturnValue: Boolean) // ___MissingVar___
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeCheckMemberCard_POSTransactionV3 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeCheckMemberCard_POSTransactionV2(var CurrInput: Text; var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;


    [IntegrationEvent(false, false)]
    internal procedure OnGetMemberInfoForPOSFailed(var CurrInput: Text; ResponseCode: Code[30]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterGetVoucherNoValidateDataEntryInputV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterGetVoucherNoValidateDataEntryInput(var POSDataEntryTypeCode: Code[20]; var PosDataEntryBalanceOnly: Boolean; VoucherNo: Code[20]; var ErrorOccured: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeExtraPrintRequired(var ReturnValue: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterGetMemberDescription(var POSTransLine: Record "LSC POS Trans. Line"; MemberName: Text; MemberCardNo: Text[100])
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterValidateRecordIDInputBarcodes(inRecRef: RecordRef; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeGetDataEntryProcessInfoCodeV2(var Infocode: Record "LSC Infocode"; var SkipInput: Boolean; var MoreInfo: Boolean; var IsHandled: Boolean; var IsExit: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCustomerOrderCreated(var REC: Record "LSC POS Transaction"; var DataBuffer: Record "LSC Customer Order Header" temporary; var DataLinesBuffer: Record "LSC Customer Order Line" temporary; var DataDiscountLineBuffer: Record "LSC CO Discount Line" temporary; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterMarkPressed(POSTransaction: Record "LSC POS Transaction"; POSTransLine: Record "LSC POS Trans. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeInsertMemberLine(var Rec: Record "LSC POS Transaction"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeTD_TenderDeclEndOfDayPressed(Rec: Record "LSC POS Transaction"; var GlobalMenuLine: Record "LSC POS Menu Line")
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC Safe Management Events".', '28.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnBeforeTendDeclareLogOff(EndOfDay: Boolean; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC Safe Management Events".', '28.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnAfterTendDeclareLogOff(EndOfDay: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterItemLineGetValuesFromDatabarV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterItemLineGetValuesFromDatabar(Databar: Text; var NewLine: record "LSC POS Trans. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeCurrencyKeyPressedV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeCurrencyKeyPressed(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var CurrCode: Code[10]; var CurrStatus: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(true, false)]
    [Obsolete('Use TenderKeyPressedEx_OnBeforeRecModifyV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure TenderKeyPressedEx_OnBeforeRecModify(var POSTransaction: Record "LSC POS Transaction"; var PaymentAmount: Decimal; TenderType: Record "LSC Tender Type"; var CurrInput: Text; var Balance: Decimal; var ErrorTextIfNotProceed: Text; var Handled: Boolean);
    begin
    end;

    [IntegrationEvent(true, false)]
    [Obsolete('Use TenderKeyPressedEx_OnAfterTenderChargeSelectV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure TenderKeyPressedEx_OnAfterTenderChargeSelect(var POSTransaction: Record "LSC POS Transaction"; var PaymentAmount: Decimal; TenderType: Record "LSC Tender Type"; var CurrInput: Text; CardType: Code[10]; var Balance: Decimal; TenderChargeSelect: Integer; OldCurrInput: Decimal; var Tmp: Record "LSC Report Temp Table" temporary; var ErrorTextIfNotProceed: Text; var Handled: Boolean);
    begin
    end;

    [IntegrationEvent(true, false)]
    [Obsolete('Use TenderKeyPressedEx_OnBeforeValidateCurrInputV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure TenderKeyPressedEx_OnBeforeValidateCurrInput(var POSTransaction: Record "LSC POS Transaction"; var PaymentAmount: Decimal; TenderType: Record "LSC Tender Type"; var CurrInput: Text; var Balance: Decimal; var ErrorTextIfNotProceed: Text; var Handled: Boolean)
    begin
    end;

    [IntegrationEvent(true, false)]
    [Obsolete('Use TenderKeyPressedEx_OnCancelPaymentOnBeforeExitV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure TenderKeyPressedEx_OnCancelPaymentOnBeforeExit(var POSTransaction: Record "LSC POS Transaction"; PaymentAmount: Decimal; TenderType: Record "LSC Tender Type"; CurrInput: Text; Balance: Decimal; KeyboardAmount: Boolean);
    begin
    end;

    [IntegrationEvent(true, false)]
    [Obsolete('Use TenderKeyPressedEx_OnValidateTenderOnBeforeErrorBeepV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure TenderKeyPressedEx_OnValidateTenderOnBeforeErrorBeep(var POSTransaction: Record "LSC POS Transaction"; PaymentAmount: Decimal; TenderType: Record "LSC Tender Type"; CurrInput: Text; Balance: Decimal; KeyboardAmount: Boolean; var InfoTextDescription: Text);
    begin
    end;

    [IntegrationEvent(true, false)]
    [Obsolete('Use TenderKeyPressedEx_OnBeforeTenderCheckLoyaltyV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure TenderKeyPressedEx_OnBeforeTenderCheckLoyalty(var POSTransaction: Record "LSC POS Transaction"; PaymentAmount: Decimal; TenderType: Record "LSC Tender Type"; CurrInput: Text; Balance: Decimal; KeyboardAmount: Boolean; var InfoTextDescription: Text; var IsHandled: boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCheckShowNumericKeyboard_TenderKeyPressedEx(POSTransaction: Record "LSC POS Transaction"; TenderType: Record "LSC Tender Type"; var ShowNumKeypadCheck: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeAskForQRCodeV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeAskForQRCode(var CurrInput: Text; var IsHandled: Boolean)
    begin
    end;

    #region NA Localization
    [IntegrationEvent(false, false)]
    internal procedure OnFindPosCommandBeforeValidateInput(PosCommand: Enum "LSC POS Command"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure ItemLineOnAfterCheckVATSetups(var POSTransaction: Record "LSC POS Transaction"; var Item: Record Item; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure ItemLineOnAfterEvaluateSalesIsReturnSales(var POSTransaction: Record "LSC POS Transaction"; var Item: Record Item; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeEvaluateSaleIsReturnItemPhase1(POSTransaction: Record "LSC POS Transaction"; ItemLine: Record "LSC POS Trans. Line"; var AskForReturnWeightUsingScale: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use InsertPaymentLineOnBeforeSetAmountsMultiplyInTenderOperationsV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure InsertPaymentLineOnBeforeSetAmountsMultiplyInTenderOperations(TenderType: Record "LSC Tender Type"; var NewLine: Record "LSC POS Trans. Line"; PosFuncProfile: Record "LSC POS Func. Profile"; PaymentAmount: Decimal; var isHandled: Boolean)
    begin
    end;

    [Obsolete('Use OnInsertPaymentLineOnBeforeSetAmountsMultiplyInTenderOperations in "LSC Payment Events" instead', '29.0')]
    [IntegrationEvent(false, false)]
    internal procedure InsertPaymentLineOnBeforeSetAmountsMultiplyInTenderOperationsV2(TenderType: Record "LSC Tender Type"; var NewLine: Record "LSC POS Trans. Line"; PosFuncProfile: Record "LSC POS Func. Profile"; var TransactionContext: Record "LSC POS Transaction Context"; var isHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnTransactionTenderedAfterInitAmountsV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnTransactionTenderedAfterInitAmounts(var REC: Record "LSC POS Transaction"; var TenderType: Record "LSC Tender Type"; var PaymentAmount: Decimal; var ChangeTender: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCheckStoreVATGroupCodeIsEmpty(Store: Record "LSC Store"; var SkipVatProdPostGrpLimitationCheck: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnTenderKeyPressedExAfterInitNewLine(var REC: Record "LSC POS Transaction"; var TenderType: Record "LSC Tender Type"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeRoundPaymentAmount_TenderKeyPressedExV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeRoundPaymentAmount_TenderKeyPressedEx(var REC: Record "LSC POS Transaction"; TenderType: Record "LSC Tender Type"; PosFuncProfile: Record "LSC POS Func. Profile"; var Balance: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeClearPrepaymentFromCustomer(Rec: Record "LSC POS Transaction"; var Customer: Record Customer; StoreSetup: Record "LSC Store")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforePosFuncChangeVATBusOnLinev2(var POSTransaction: Record "LSC POS Transaction"; var Customer: Record Customer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeInsertIncExpLineValidateAmountV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeInsertIncExpLineValidateAmount(var NewLine: Record "LSC POS Trans. Line"; var PaymentAmount: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterOfferPosCalcDeletAllProcessCustomer(var POSTransLine2: Record "LSC POS Trans. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterCalculateAmountToDiscDiscAmountGetAmountToDiscount(var POSTransLine: Record "LSC POS Trans. Line"; var AmountToDisc: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeGetBalanceCalcTotalsV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeGetBalanceCalcTotals(var POSTransaction: Record "LSC POS Transaction"; var PosFuncProfile: Record "LSC POS Func. Profile"; var Balance: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnTotalPressedBeforeDisplayTotalV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnTotalPressedBeforeDisplayTotal(PosFuncProfile: Record "LSC POS Func. Profile"; Balance: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnTotalPressedAfterSetInfoTextDescriptionsV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnTotalPressedAfterSetInfoTextDescriptions(var CustomerOrderLine_Temp: Record "LSC Customer Order Line" temporary; PosFuncProfile: Record "LSC POS Func. Profile"; var InfoTextDescription: Text; var InfoTextDescription2: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnTotDiscAmPressedAfterCalcNewBalanceV2(Rec: Record "LSC POS Transaction"; NewBalance: Decimal; var Tax: Decimal; var AmDec: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnValidatePriceCheckAfterInitTmpLine(var TmpLine: Record "LSC POS Trans. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnMakeRepayTransBeforeInsertLineRec(var POSTransLine: Record "LSC POS Trans. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeGetNewBalance(PosTrLine: Record "LSC POS Trans. Line"; var NewBalance: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnStartNewTransactionBeforeInsertLoadCardNoInNewTrans(var POSTransaction: Record "LSC POS Transaction"; Store: Record "LSC Store")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeInsertIncExpLine(var NewLine: Record "LSC POS Trans. Line"; POSTransaction: Record "LSC POS Transaction"; TransIncomeExpenseEntry_L: Record "LSC Trans. Inc./Exp. Entry")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnNextInfoPhase103AfterValidateInfo(var POSTransaction: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterNextInfoPhase201V2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterNextInfoPhase201(Item: Record Item; var CurrInput: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterGetTotalNetAmount(var POSTransaction: Record "LSC POS Transaction"; var TotalNetAmount: Decimal)
    begin
    end;
    #endregion NA Localization

    [IntegrationEvent(false, false)]
    internal procedure OnCustomerOrderBeforeEnterShippingCost(var POSTransaction: Record "LSC POS Transaction"; var CustOrderHeaderTemp: Record "LSC Customer Order Header" temporary; var CustOrderLineTemp: Record "LSC Customer Order Line" temporary; var CustOrderDicLineTemp: Record "LSC CO Discount Line" temporary; var IsHandled: Boolean)
    begin
    end;


    [integrationEvent(false, false)]
    internal procedure OnBeforeCreateOrderOnPOS(PosTransaction: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeNegQtyChangeErrorV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeNegQtyChangeError(var REC: Record "LSC POS Transaction"; var LineRec: Record "LSC POS Trans. Line"; var CurrInput: Text; var Dec: Decimal; var ErrorText: Text[250]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnProcessCouponBeforeInsertCouponLine(var CouponEntry: Record "LSC Coupon Entry")
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterLineSalesTypeChangeV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterLineSalesTypeChange(var POSTransaction: Record "LSC POS Transaction"; var NewLine: Record "LSC POS Trans. Line"; var LineSalesType: Code[20]; var LinePriceGroup: Code[10]; var CalcPriceNeeded: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterInfoSubCodeSetFilter(Info: Record "LSC Infocode"; var SubInfo: record "LSC Information Subcode")
    begin
    end;

    [IntegrationEvent(true, false)]
    internal procedure OnBeforeSeekAuthorisation(var REC: Record "LSC POS Transaction"; var CardEntryNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(true, false)]
    [Obsolete('Moved to "LSC Card Payment Events" codeunit and renamed to OnBeforeIsOverTenderingAllowed. CardNo: parameter added to new event should be set if IEFTUtil.GetCardType was implemented', '29.0')]
    internal procedure ValidateCard_OnBeforeCheckOverTender(var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use TenderKeyPressedEx_OnAfterCalculatePaymentAmountV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure TenderKeyPressedEx_OnAfterCalculatePaymentAmount(TenderType: Record "LSC Tender Type"; PaymentAmount: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeRunProcessExternalCommand(POSMenuLine: Record "LSC POS Menu Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeExchangePressedV2 instead', '27.0')]
    internal procedure OnBeforeExchangePressed(ExchangeParameter: Text; var REC: Record "LSC POS Transaction"; var ExchangeTransaction: Record "LSC Transaction Header"; var POSRefundMgt: Codeunit "LSC POS Refund Mgt."; var stateTxt: Code[30]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeExchangePressedV3 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeExchangePressedV2(ExchangeParameter: Text; var REC: Record "LSC POS Transaction"; var ExchangeTransaction: Record "LSC Transaction Header"; POSRefundMgt: Interface "LSC IRefundManagement"; var stateTxt: Code[30]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeConfirmCOFullPaymentV3 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeConfirmCOFullPayment(DataLinesBuffer: Record "LSC Customer Order Line" temporary; CustomerOrderLine_Temp: Record "LSC Customer Order Line" temporary; var PrepayCustomerOrder: Boolean; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterNewLineInsertTextLinkPressed(var POSTransLine: Record "LSC POS Trans. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforePostAndDeleteTransaction(var POSTransaction: Record "LSC POS Transaction"; var POSTransPostingStateTemp: Record "LSC POS Trans. Posting State" temporary; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterCheckCustomerOrderInEditMemberContactV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterCheckCustomerOrderInEditMemberContact(var POSTransaction: Record "LSC POS Transaction"; var gOldMemberCardNo: Text; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterCheckCustomerOrderInInputMemberContact(var POSTransaction: Record "LSC POS Transaction"; var CardNo: Text; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterDiscResetPressed(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterSwitchSalesTypeInPosTransLine(var POSTransaction: Record "LSC POS Transaction"; var PosTrLine: Record "LSC POS Trans. Line"; SalesTypeIn: code[20]; Store: Record "LSC Store")
    begin
    end;

    [IntegrationEvent(true, false)]
    [Obsolete('Use OnAfterQtyValidateInsertItemLineV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterQtyValidateInsertItemLine(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; DealNo: Code[20]; LinkedItemsActive: Boolean; FromLineNo: Integer)
    begin
    end;

    [IntegrationEvent(true, false)]
    [Obsolete('Use OnBeforeTmpPosTransGetSuspendV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeTmpPosTransGetSuspend(var POSTransaction: Record "LSC POS Transaction"; var LastSlipNo: code[20]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(true, false)]
    [Obsolete('Use OnBeforeAskForQtyItemPhase2V2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeAskForQtyItemPhase2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var MultiplyWith: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(true, false)]
    [Obsolete('Use OnAfterCommitSuspendV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterCommitSuspend(var POSTransaction: Record "LSC POS Transaction"; var LastSlipNo: code[20])
    begin
    end;

    [IntegrationEvent(true, false)]
    internal procedure OnBforeProcessTransactionForSuspensionByState(var POSTransaction: Record "LSC POS Transaction"; var POSTransSuspensionState: Record "LSC POS Trans. Susp. State"; Var IsHandled: boolean)
    begin
    end;

    [IntegrationEvent(true, false)]
    internal procedure OnAfterDealPressed(var rec: record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(true, false)]
    internal procedure OnBeforePLUKEYPressed(var POSTransaction: Record "LSC POS Transaction"; var PluNo: Text[30]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCheckPriceZero(var Price: Decimal; var Item: Record Item; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(true, false)]
    internal procedure OnBeforeInfoKeyPressed(var MenuLine: Record "LSC POS Menu Line"; var Infocode: Text[30]; var LineRec: Record "LSC POS Trans. Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(true, false)]
    [Obsolete('Use OnAfterTenderCheckloyaltyV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterTenderCheckloyalty(var POSTransaction: Record "LSC POS Transaction"; var AmountInCurrency: Decimal; var PointStatus: Decimal; var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(true, false)]
    [Obsolete('Use OnBeforeTenderCheckloyaltyV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeTenderCheckloyalty(var POSTransaction: Record "LSC POS Transaction"; var AmountInCurrency: Decimal; var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeGetReferencedRefundCardEntry(POSTransaction: Record "LSC POS Transaction"; var ReferencedCardEntry: Record "LSC POS Card Entry"; var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(true, false)]
    internal procedure OnBeforeValidateDateEntry(BarcodeMask: Record "LSC Barcode Mask"; FunctionSetup: Record "LSC POS Command"; CurrInput: Text; OkNewInput: Boolean; var Match: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeValidateItemQty(var POSTransLine: Record "LSC POS Trans. Line"; var NewQuantity: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeValidateItemQtyOnValidateInfocodeV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeValidateItemQtyOnValidateInfocode(var POSTransLine: Record "LSC POS Trans. Line"; var NewQuantity: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeOpenNumericKeyboardOnInputMemberCardV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeOpenNumericKeyboardOnInputMemberCard(var CurrInput: Text; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterFilterLinkedItems(POSTransLine: Record "LSC POS Trans. Line"; Item: Record Item; GLobalSalesType: Code[20]; var LinkedItem: Record "LSC Linked Item")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeOpenCreatePanelV2(POSTransaction: Record "LSC POS Transaction"; var CustomerOrderHeaderTemp: Record "LSC Customer Order Header" temporary; var CustomerOrderLineTemp: Record "LSC Customer Order Line" temporary; var CustomerOrderPayment_Temp: Record "LSC Customer Order Payment" temporary; var CustomerOrderDiscountLineTemp: Record "LSC CO Discount Line" temporary; var MemberAccountTemp: Record "LSC Member Account" temporary; var MemberContactTemp: Record "LSC Member Contact" temporary; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeCOAmountCheckV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeCOAmountCheck(var POSTransaction: Record "LSC POS Transaction"; var CurrentPaymentAmount: decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnCancelPressedOnBeforeSelectDefaultMenu(var POSTransaction: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnProcessCouponOnAfterSelectDefaultMenu(var POSTransaction: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeSetAmountInCurrencyOnCurrencyKeyPressedV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeSetAmountInCurrencyOnCurrencyKeyPressed(var POSTransaction: Record "LSC POS Transaction"; var AmountInCurrency: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeSetAmountInCurrencyOnCurrencyKeyPressedV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterGetAvailablePointsOnCurrencyKeyPressed(var POSTransaction: Record "LSC POS Transaction"; var AmountInCurrency: Decimal; var AvailablePoints: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforePosMessageOnCurrencyKeyPressedV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforePosMessageOnCurrencyKeyPressed(var POSTransaction: Record "LSC POS Transaction"; var AmountInCurrency: Decimal; var AvailablePoints: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeLoadMemberInfoOnCheckMemberCardV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeLoadMemberInfoOnCheckMemberCard(var POSTransaction: Record "LSC POS Transaction"; var CurrInput: Text; var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeEFTTestVoidCardEntryOnProcessRefundSelection(var POSTransaction: Record "LSC POS Transaction"; var RefundTransaction: Record "LSC Transaction Header"; var VoidCardEntry: Record "LSC POS Card Entry"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeApplyStoreInventoryProfileFilterInInventoryLookupPressed(StoreSetup: record "LSC Store"; var InvLookup: record "LSC Inventory Lookup table"; var InvLookuptmp: record "LSC Inventory Lookup table"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterApplyStoreInventoryProfileFilterInInventoryLookupPressed(StoreSetup: record "LSC Store"; var InvLookup: record "LSC Inventory Lookup table"; var InvLookuptmp: record "LSC Inventory Lookup table")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeValidatingMgrKeyInVoidAndCopyTransaction(var Transaction: Record "LSC Transaction Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeExitOnCancelVoid(var POSTransaction: Record "LSC POS Transaction")
    begin
    end;

    [Obsolete('This event has been moved to codeunit "LSC Safe Management Events".', '28.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnBeforeTD_CommandPressedCallback(var TendDeclState: Code[20])
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeShowMessageOnCheckIfUserWantsToAddExtraPaymentToCOV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeShowMessageOnCheckIfUserWantsToAddExtraPaymentToCO(var PrepaycustomerOrder: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterSetItemPrice(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; SubInfo: Record "LSC Information Subcode"; ItemPrice: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterProcessInfocodeResult(PopupMenuLine: Record "LSC POS Menu Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeTSCheckError(var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeTSSendUnsentTransactions(var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCheckRemainingAmount(var PosTransaction: Record "LSC POS Transaction"; Remaining: Decimal; RemainingFCY: Decimal; var Proceed: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnEFTPrintPending(pReceiptNo: Code[20]; pUserRejectedCardSlip: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeProcessMemberEmailInput(POSTransPostingStateTmp: Record "LSC POS Trans. Posting State" temporary; InputValue: Text; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforePickUpWarningV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforePickUpWarning(var TransHeader: Record "LSC Transaction Header"; var InfoTextDescription: Text; var InfoTextDescription2: Text; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeDisplayTotals(var PosTransaction: Record "LSC POS Transaction"; DisplayMultiply: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeZReportConfirm(var ZReportConfirm: Text; var AskUser: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeIsUOMPopUp(var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeExitAfterEachTransaction(var PosTransaction: Record "LSC POS Transaction"; NewLogin: Boolean; var ExitAfterEachTrans: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterTSSendUnsentTransactions()
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeTSSendUnsentTables()
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforePostTransactionAfterVoidOnProcessInfoCode(var POSTransaction: Record "LSC POS Transaction"; var Infocode: Record "LSC Infocode"; var POSTransLine: Record "LSC POS Trans. Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeAskForWeightScaleWeigh(Item: Record Item; var TareWeight: Decimal)
    begin
    end;

    #region New events with state object

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeRunCommandV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var POSMenuLine: Record "LSC POS Menu Line"; var TransactionContext: Record "LSC POS Transaction Context"; var isHandled: Boolean; TenderType: Record "LSC Tender Type")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterRunCommandV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var Command: Code[20]; var POSMenuLine: Record "LSC POS Menu Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeStaffLogonV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var Staff: Record "LSC Staff"; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterStaffLogonV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var Staff: Record "LSC Staff"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeOnTimerV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterKeyLockChangedV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeLoginV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context"; var ReturnValue: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterLoginV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeKeyLockChangedV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCheckMemberCard_POSTransactionV3(var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeOpenNumericKeyboardOnInputMemberCardV2(var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnProcessCustomKeyboardTriggerV2(KeyboardTrigger: Integer; InputValue: Text; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterValidateCustomerTenderV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterValidateCustomerLineV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeItemLineV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeInsertPaymentLineV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TenderTypeCode: Code[10]; var TransactionContext: Record "LSC POS Transaction Context"; var isHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterValidatePriceCheckPhase2V2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var Price: Decimal; var ItemNo: Code[20]; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean; var UOMSet: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterProcessRefundSelectionV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterValidateItemLineV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var Proceed: Boolean; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeAskForQuantityV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var Item: Record Item; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeAskForWeightV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var Item: Record Item; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Will be obsoleted when the legacy EFT functionality will be removed. Use OnBeforeRunCardOperation instead in "LSC Card Payment Events" codeunit.', '29.0')]
    internal procedure OnBeforeAskForCardV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var Proceed: Boolean; var TenderTypeCode: Code[10]; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterInsertPaymentLineV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TenderTypeCode: Code[10]; var SkipCommit: Boolean; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterTenderKeyPressedV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TenderTypeCode: Code[10]; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterTenderKeyExecutedV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TenderTypeCode: Code[10]; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterTenderKeyPressedExV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TenderTypeCode: Code[10]; var TenderAmountText: Text; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeInsertPayment_TenderKeyExecutedExV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TenderTypeCode: Code[10]; var TenderAmountText: Text; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterTenderKeyExecutedExV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TenderTypeCode: Code[10]; var TenderAmountText: Text; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeValidateCardV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TenderTypeCode: Code[10]; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterValidateCardV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TenderTypeCode: Code[10]; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeValidateCustomerV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCancelV2(var POSTransaction: Record "LSC POS Transaction"; var Hard: boolean; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeProcessBarcodeV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnProcessBarcodeV2(var POSTransaction: Record "LSC POS Transaction"; var BarcodeMask: Record "LSC Barcode Mask"; var Proceed: Boolean; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterValidateCustomerV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterValidateIncExpLineV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var Proceed: Boolean; var IncExpAccount: Record "LSC Income/Expense Account"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterValidateChangeQtyV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var Proceed: Boolean; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeValidateChangePriceV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var Proceed: Boolean; var ErrorText: Text[250]; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterValidateChangePriceV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var Proceed: Boolean; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterOpenDrawerPressedV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var RoleID: Code[10]; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Moved to "LSC Card Payment Events" codeunit. Renamed to OnAfterPreAuthPressed.', '29.0')]
    internal procedure OnAfterPreAuthPressedV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TenderTypeCode: Code[10]; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterPreAuthExecutedV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TenderTypeCode: Code[10]; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeSetFunctionModeSalesPressedV2(POSFuncProfile: Record "LSC POS Func. Profile"; POSTransaction: Record "LSC POS Transaction"; Keyed: Boolean; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeAskForPriceV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var Item: Record Item; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterAskForPriceV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var NewPOSTransLine: Record "LSC POS Trans. Line"; var Item: Record Item; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnTenderKeyPressedEx_OnBeforeCheckPrinterActiveV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TenderTypeCode: Code[10]; var TenderAmountText: Text; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnGetOrderPressedAfterInfoTextDescriptionV2(var POSTransaction: Record "LSC POS Transaction"; var DocType: Enum "Sales Document Type"; var OrderNo: Code[20]; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnInfocodeDisplayAlphabeticPadV2(var Info: Record "LSC Infocode"; var DefaultValue: Text; var LineRec: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeProcessCouponV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var ScannedDatabar: Text[100]; var CouponCodeNextItem: Code[22]; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterSalePressedStartNewTransV2(POSFuncProfile: Record "LSC POS Func. Profile"; var POSTransaction: Record "LSC POS Transaction"; Keyed: Boolean; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCheckPointBalanceV2(var Rec: Record "LSC POS Transaction"; var LineRec: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeInsertLineInsertPaymentLineV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TenderTypeCode: Code[10]; var TransactionContext: Record "LSC POS Transaction Context"; var CardEntry: Record "LSC POS Card Entry"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterPOSCommandCaseProcessedV3(PosCommand: Enum "LSC POS Command"; MenuLine: Record "LSC POS Menu Line"; var TenderType: Record "LSC Tender Type"; StoreSetup: Record "LSC Store"; var REC: Record "LSC POS Transaction"; var Currency: Record Currency; var CardEntry: Record "LSC POS Card Entry"; var TrainingActive: Boolean; var Processed: Boolean; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterCardOnFilePressedV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TenderTypeCode: Code[10]; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCurrencyKeyPressedV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CurrCode: Code[10]; var CurrStatus: Integer; var TransactionContext: Record "LSC POS Transaction Context"; pTenderType: Record "LSC Tender Type"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure TenderKeyPressedEx_OnBeforeRecModifyV2(var POSTransaction: Record "LSC POS Transaction"; TenderType: Record "LSC Tender Type"; var ErrorTextIfNotProceed: Text; var TransactionContext: Record "LSC POS Transaction Context"; var Handled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure TenderKeyPressedEx_OnAfterTenderChargeSelectV2(var POSTransaction: Record "LSC POS Transaction"; TenderType: Record "LSC Tender Type"; OldCurrInput: Decimal; var Tmp: Record "LSC Report Temp Table" temporary; var ErrorTextIfNotProceed: Text; var TransactionContext: Record "LSC POS Transaction Context"; var Handled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure TenderKeyPressedEx_OnBeforeValidateCurrInputV2(var POSTransaction: Record "LSC POS Transaction"; TenderType: Record "LSC Tender Type"; var ErrorTextIfNotProceed: Text; var TransactionContext: Record "LSC POS Transaction Context"; var Handled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Moved to codeunit "LSC POS Devices Events" where the QR code that was scanned needs to be returned in a new QRCode variable', '29.0')]
    internal procedure OnBeforeAskForQRCodeV2(var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeNegQtyChangeErrorV2(var REC: Record "LSC POS Transaction"; var LineRec: Record "LSC POS Trans. Line"; var Dec: Decimal; var ErrorText: Text[250]; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeLoadMemberInfoOnCheckMemberCardV2(var POSTransaction: Record "LSC POS Transaction"; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterGetContextV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeGetContextV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterNextInfoPhase201V2(Item: Record Item; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterItemLineV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure ItemLineOnCheckRetrievedFromReceiptV2(POSTransaction: Record "LSC POS Transaction"; var NewLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeInsertItemLineV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var CompressEntry: Boolean; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterInsertItemLineV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterCardOnFileExecutedV2(POSTransaction: Record "LSC POS Transaction"; POSTransLine: Record "LSC POS Trans. Line"; TenderTypeCode: Code[10]; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeIncExpLineV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterIncExpLineV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterDiscPrDiscountLineV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterDiscPrNegativeDiscountLineV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterDiscAmDiscountLineV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterDiscAmNegativeDiscountLineV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeChangeQtyV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterChangeQtyV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeChangePriceV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterChangePriceV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnInfocodeDisplayNumpadV2(var Infocode: Record "LSC Infocode"; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeTotDiscAmV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnTotDiscAmPressedOnBeforeTotDiscAmPressCheck(POSTransaction: Record "LSC POS Transaction"; LineRec: Record "LSC POS Trans. Line"; CurrInput: Text; var ErrorText: Text; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterTotDiscAmV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeTotDiscPrV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterTotDiscPrV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeOpenDrawerV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeRetSuspendedV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterRetSuspendedV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeInsertNewTransactionV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterInsertNewTransactionV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterProcessBarcodeV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeValidatePriceCheckV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeNegAdjV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterProcessSalesPersonV2(POSFuncProfile: Record "LSC POS Func. Profile"; POSTransaction: Record "LSC POS Transaction"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterSelectCustomerV3(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeChangeUnitOfMeasureV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterChangeUnitOfMeasureV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCloseFormV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterAddCardToFileExecutedV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterAddCardPressedV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterWaitDrawerClosedV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeTransactionTenderedV2(var POSTransaction: Record "LSC POS Transaction"; var TenderType: Record "LSC Tender Type"; var TmpAmount: Decimal; var RoundedValue: Boolean; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeRoundPaymentAmount_TenderKeyPressedExV2(var REC: Record "LSC POS Transaction"; TenderType: Record "LSC Tender Type"; PosFuncProfile: Record "LSC POS Func. Profile"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeGetBalanceCalcTotalsV2(var POSTransaction: Record "LSC POS Transaction"; var PosFuncProfile: Record "LSC POS Func. Profile"; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterCalcTotalsV2(var Rec: Record "LSC POS Transaction"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeAskForSuggestedQtyItemPhase2V3(var SuggestedQty: Decimal; var PosTransLine: Record "LSC POS Trans. Line"; Item: Record Item; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure ItemLineOnAfterItemGetV2(var POSTransLine: Record "LSC POS Trans. Line"; var Proceed: Boolean; Item: Record Item; var TransactionContext: Record "LSC POS Transaction Context"; REC: Record "LSC POS Transaction"; var ErrorText: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeExchangePressedV3(ExchangeParameter: Text; var REC: Record "LSC POS Transaction"; var ExchangeTransaction: Record "LSC Transaction Header"; POSRefundMgt: Interface "LSC IRefundManagement"; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeExchangeProcessLookupResultV3(var REC: Record "LSC POS Transaction"; POSRefundMgt: Interface "LSC IRefundManagement"; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterLineSalesTypeChangeV2(var POSTransaction: Record "LSC POS Transaction"; var NewLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context"; var CalcPriceNeeded: Boolean)
    begin
    end;

    [IntegrationEvent(true, false)]
    internal procedure OnAfterCommitSuspendV2(var POSTransaction: Record "LSC POS Transaction"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(true, false)]
    internal procedure OnBeforeTmpPosTransGetSuspendV2(var POSTransaction: Record "LSC POS Transaction"; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCustomerOrderPaymentV2(var POSTransaction: Record "LSC POS Transaction"; POSTransLine: Record "LSC POS Trans. Line"; var CustomerOrderLine_Temp: Record "LSC Customer Order Line" temporary; var TransactionContext: Record "LSC POS Transaction Context"; var ReturnValue: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeAskConfirmationOnValidateCustomerV2(CustomerNo: code[20]; var CustConfirmOk: Boolean; var TransactionContext: Record "LSC POS Transaction Context");
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterTransactionTenderedV2(var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnTotalPressedAfterSetInfoTextDescriptionsV2(var CustomerOrderLine_Temp: Record "LSC Customer Order Line" temporary; PosFuncProfile: Record "LSC POS Func. Profile"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnValidatePriceCheckBeforeTransPerDiscDeleteV2(TmpLine: Record "LSC POS Trans. Line"; TransPerDisc: Record "LSC POS Trans. Per. Disc. Type"; var TmpDiscPrice: Decimal; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforePickUpWarningV2(var TransHeader: Record "LSC Transaction Header"; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(true, false)]
    internal procedure TenderKeyPressedEx_OnValidateTenderOnBeforeErrorBeepV2(var POSTransaction: Record "LSC POS Transaction"; TenderType: Record "LSC Tender Type"; var TransactionContext: Record "LSC POS Transaction Context");
    begin
    end;

    [IntegrationEvent(true, false)]
    internal procedure TenderKeyPressedEx_OnBeforeTenderCheckLoyaltyV2(var POSTransaction: Record "LSC POS Transaction"; TenderType: Record "LSC Tender Type"; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCheckPermissionItemOnDiscAmPressedV2(LineRec: Record "LSC POS Trans. Line"; OldAmount: Decimal; AmDec: Decimal; var TransactionContext: Record "LSC POS Transaction Context"; AmountToDisc: Decimal; var IsHandled: Boolean; var ExitProcedure: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterValidatePriceCheckV2(ItemDescription: Text; Qty: Decimal; PriceCheckPrice: Decimal; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeShowMessageOnCheckIfUserWantsToAddExtraPaymentToCOV2(var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeSetCOPaymentAmtOnTenderKeyPressedExV2(var POSTransaction: Record "LSC POS Transaction"; var CustomerOrderHeader_Temp: Record "LSC Customer Order Header" temporary; var CustomerOrderLine_Temp: Record "LSC Customer Order Line" temporary; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnVoidLineV2(var POSTransLine: Record "LSC POS Trans. Line"; var IsHandled: Boolean; var TenderType: Record "LSC Tender Type"; StoreSetup: Record "LSC Store"; var REC: Record "LSC POS Transaction"; var CardEntry: Record "LSC POS Card Entry"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeConfirmCOFullPaymentV2(DataLinesBuffer: Record "LSC Customer Order Line" temporary; CustomerOrderLine_Temp: Record "LSC Customer Order Line" temporary; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnTransactionTenderedAfterInitAmountsV2(var REC: Record "LSC POS Transaction"; var TenderType: Record "LSC Tender Type"; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCOAmountCheckV2(var POSTransaction: Record "LSC POS Transaction"; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnSelectTenderTypeV2(var TenderType: Record "LSC Tender Type"; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeEnterTenderTypeAmountV2(StoreNo: Code[10]; TenderTypeCode: Code[10]; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeInsertIncExpLineValidateAmountV2(var NewLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeValidateItemQtyOnValidateInfocodeV2(var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeIsBlockSaleOnPOSV2(IsReturnSale: Boolean; Item: Record Item; var FixedQty: Decimal; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(true, false)]
    internal procedure OnBeforeAskForQtyItemPhase2V2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeInsertTotalBenefitsLineV2(var POSTransaction: Record "LSC POS Transaction"; var TransBenefitCollectBuffer: Record "LSC Trans. Disc. Benefit Entry" temporary; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnMultiplyQtyAfterMultiplyWithCalcV2(var POSTransaction: Record "LSC POS Transaction"; var MutiplyValue: Decimal; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeSetAmountInCurrencyOnCurrencyKeyPressedV2(var POSTransaction: Record "LSC POS Transaction"; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterGetAvailablePointsOnCurrencyKeyPressedV2(var POSTransaction: Record "LSC POS Transaction"; var TransactionContext: Record "LSC POS Transaction Context"; var AvailablePoints: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(true, false)]
    internal procedure OnAfterTenderCheckloyaltyV2(var POSTransaction: Record "LSC POS Transaction"; var TransactionContext: Record "LSC POS Transaction Context"; var PointStatus: Decimal; var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforePosMessageOnCurrencyKeyPressedV2(var POSTransaction: Record "LSC POS Transaction"; var TransactionContext: Record "LSC POS Transaction Context"; var AvailablePoints: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(true, false)]
    internal procedure OnBeforeTenderCheckloyaltyV2(var POSTransaction: Record "LSC POS Transaction"; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(true, false)]
    internal procedure OnBeforeSetTrackingV2(var POSTrans: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var SerialTracking: Boolean; var LotTracking: Boolean; var SerialNo: Code[50]; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterGetVoucherNoValidateDataEntryInputV2(var TransactionContext: Record "LSC POS Transaction Context"; VoucherNo: Code[20]; var ErrorOccured: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterCheckCustomerOrderInEditMemberContactV2(var POSTransaction: Record "LSC POS Transaction"; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(true, false)]
    internal procedure OnAfterQtyValidateInsertItemLineV2(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterItemLineGetValuesFromDatabarV2(var TransactionContext: Record "LSC POS Transaction Context"; var NewLine: record "LSC POS Trans. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnTotalPressedBeforeDisplayTotalV2(PosFuncProfile: Record "LSC POS Func. Profile"; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure TenderKeyPressedEx_OnAfterCalculatePaymentAmountV2(TenderType: Record "LSC Tender Type"; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(true, false)]
    internal procedure TenderKeyPressedEx_OnCancelPaymentOnBeforeExitV2(var POSTransaction: Record "LSC POS Transaction"; TenderType: Record "LSC Tender Type"; var TransactionContext: Record "LSC POS Transaction Context");
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnInit_OnAfterGetPOSTransactionV2(var POSTransaction: Record "LSC POS Transaction"; CurrDinResNo: code[20]; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    #endregion

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeCheckMSRCardInputV2 instead.', '27.1')]
    internal procedure OnBeforeCheckMSRCardInput(var msrCards: Record "LSC MSR Card Link Setup"; var CurrInput: Text; var Result: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCheckMSRCardInputV2(var msrCards: Record "LSC MSR Card Link Setup"; var TransactionContext: Record "LSC POS Transaction Context"; var Result: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterGetSuspendSalesTypeSuspendPaymentCheckReturnsError(POSTransaction: Record "LSC POS Transaction"; var SalesType: Record "LSC Sales Type"; var Ishandled: boolean; var Result: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeProcessReceiptBarcodeV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeProcessReceiptBarcode(REC: Record "LSC POS Transaction"; var CurrInput: Text; var Success: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeProcessReceiptBarcodeV2(REC: Record "LSC POS Transaction"; var TransactionContext: Record "LSC POS Transaction Context"; var Success: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeEmailReceiptFromTrans(TmpTrans: Record "LSC Transaction Header" temporary; Invoice: Boolean; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterEmailReceiptFromTrans(TmpTrans: Record "LSC Transaction Header" temporary; Invoice: Boolean);
    begin
    end;


    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterCreateDataEntryProcessInfoCodeV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnAfterCreateDataEntryProcessInfoCode(var REC: Record "LSC POS Transaction"; var LineRec: Record "LSC Pos Trans. Line"; var CurrInput: Text; var Success: Boolean; var Infocode: Record "LSC Infocode"; var SkipInput: Boolean; var MoreInfo: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterCreateDataEntryProcessInfoCodeV2(var REC: Record "LSC POS Transaction"; var LineRec: Record "LSC Pos Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context"; var Success: Boolean; var Infocode: Record "LSC Infocode"; var SkipInput: Boolean; var MoreInfo: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnBeforeItemLineCheckRetrievedFromReceiptV2 instead. Global variables that were in POS Transaction codeunit are now accessible via Pos Transaction Context temporary table', '28.0')]
    internal procedure OnBeforeItemLineCheckRetrievedFromReceipt(POSTransaction: Record "LSC POS Transaction"; var NewLine: Record "LSC POS Trans. Line"; var CurrInput: Text; var IsHandled: Boolean; MultiplyWith: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeItemLineCheckRetrievedFromReceiptV2(POSTransaction: Record "LSC POS Transaction"; var NewLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforePOSTransactionAskForLotNo(var NewLine: Record "LSC Pos Trans. Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterLoadMemberInfo(var ClubRec: Record "LSC Member Club"; var AccountRec: Record "LSC Member Account"; var MemberRec: Record "LSC Member Contact"; var CardRec: Record "LSC Membership Card"; var ErrorTxt: Text; var ReturnValue: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnCreateorderPressedBeforeUpdateSHSL(PosTransaction: Record "LSC POS Transaction"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnInitStoreMismatch(ErrorMessage: Text; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(true, false)]
    internal procedure OnAfterItemLine2(var LineRec: Record "LSC POS Trans. Line"; var NewLine: Record "LSC POS Trans. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnTenderKeyPressedExStoreMismatch(ErrorMessage: Text; CurrentStore: Code[10]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeInsertPayment_TenderKeyPressedEx(var POSTransaction: Record "LSC POS Transaction"; var CustomerOrderHeader_Temp: Record "LSC Customer Order Header" temporary;
                                                        var CustomerOrderLine_Temp: Record "LSC Customer Order Line" temporary; var CustomerOrderDiscountLine_Temp: Record "LSC CO Discount Line" temporary;
                                                        var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeOpenNumericKeyboardOnTenderKey(var REC: Record "LSC POS Transaction"; TenderTypeCode: Code[10]; var TransactionContext: Record "LSC POS Transaction Context"; var PaymentAmountToShow: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeVoucherOpenNumericKeyboard(var REC: Record "LSC POS Transaction"; TenderTypeCode: Code[10]; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnDifferentDiscGroup(var PosTransaction: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(true, false)]
    internal procedure OnBeforeDiscPrPressed(var LineRec: Record "LSC POS Trans. Line"; var IsHandled: Boolean; Dec: Decimal)
    begin
    end;

    [IntegrationEvent(true, false)]
    internal procedure OnAfterDiscPrPressed(var LineRec: Record "LSC POS Trans. Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeValidateDiscIncomeExpence(var LineRec: Record "LSC POS Trans. Line"; POSMenuLine: Record "LSC POS Menu Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeInsertTransDiscPercent(var LineRec: Record "LSC POS Trans. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterAdjustingDiscountAmount(var LineRec: Record "LSC POS Trans. Line"; var AmDec: Decimal; var PayAmount: Boolean)
    begin
    end;

    [IntegrationEvent(true, false)]
    internal procedure OnDiscAmtPressed(var LineRec: Record "LSC POS Trans. Line"; var IsHandled: Boolean; DecPr: Decimal; var PayAmount: Boolean; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(true, false)]
    internal procedure OnBeforeValidateChangeQty(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var Proceed: Boolean; var ErrorText: Text[250]; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [Obsolete('Use OnBeforeValidateQuantityV2 instead.', '29.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnBeforeValidateQuantity(var NewQuantity: Decimal; var Line: Record "LSC POS Trans. Line"; var IsHandled: Boolean; StoreNo: Code[10]; Scanned: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeValidateQuantityV2(var TransactionContext: Record "LSC POS Transaction Context"; var Line: Record "LSC POS Trans. Line"; var NewQuantity: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnProcessBlankInfoDisplayOption(Info: Record "LSC Infocode"; POSTerminal: Record "LSC POS Terminal"; CurrInput: Text; var Handled: Boolean)
    begin
    end;

    [IntegrationEvent(true, false)]
    internal procedure OnBeforeApplyCouponsToTransactionOnTotalPressed(POSTransaction: Record "LSC POS Transaction"; CollectingOrder: Boolean)
    begin
    end;

    [IntegrationEvent(true, false)]
    internal procedure OnBeforePeriodicDiscAndAdditionalBenefitCalcOnTotalPressed(POSTransaction: Record "LSC POS Transaction"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforePostTransaction(var Rec: Record "LSC POS Transaction"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnItemNoPressed(REC: Record "LSC POS Transaction"; var TransactionContext: Record "LSC POS Transaction Context"; var Handled: Boolean)
    begin
    end;

    [IntegrationEvent(true, false)]
    internal procedure OnBeforeCouponPressed(POSTransaction: Record "LSC POS Transaction"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterClearGlobs()
    begin
    end;

    [IntegrationEvent(true, false)]
    internal procedure OnBeforeValidateInputEx(BarcodeMask: Record "LSC Barcode Mask"; FunctionSetup: Record "LSC POS Command"; OkNewInput: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(true, false)]
    internal procedure OnBeforeItemNoPressedInProcessBarCode(BarcodeMask: Record "LSC Barcode Mask"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCopyTransRefundInfo(var RefundTrans: Record "LSC Transaction Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnProcessRefundSelection(OriginalTransaction: Record "LSC Transaction Header"; var POSTransaction: Record "LSC POS Transaction"; isPostVoid: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeAskForLotNo(var POSTransaction: Record "LSC POS Transaction"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeInfocodeRequestOnLine(InfoUtil: Codeunit "LSC POS Infocode Utility"; Requested: Enum "LSC POS Trans. Request Infoc."; var PosTransLine: Record "LSC POS Trans. Line"; var Handled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeValidateSerialLotInput(var SerialNo: Code[20]; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeInputValidateCusInvNoInp_InvPmtAmt(var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeLookup(var FormID: Code[20])
    begin
    end;

    [IntegrationEvent(true, false)]
    internal procedure OnBeforeProcessScannerInput(var pScanInput: Text; StoreSetup: Record "LSC Store")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterRetrieveSusp(Var PosTransaction: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(true, false)]
    internal procedure OnBeforeCheckIfZReportPrinted(var StoreSetup: Record "LSC Store"; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeFindPOSTrLineCHSALESTYPELINES()
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeFindPOSTrLineCHSALESTYPETRANS()
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeAddOffers()
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeInsertCouponPaymentLine(var Rec: Record "LSC POS Transaction"; var TransactionContext: Record "LSC POS Transaction Context"; CouponBarcode: Code[22])
    begin
    end;

    /// <summary>
    /// Raised at the end of ProcessAddBenefits. BenefitsOffered = true means benefits were offered and the
    /// pop-up was requested (not necessarily that the panel opened). TempOfferedBenefits is a snapshot taken before the
    /// pop-up and is empty when BenefitsOffered is false; changes made to it are ignored. The user's selection
    /// is applied later (see OnAfterProcessAddBenefitsEx). The event can fire several times per transaction (TOTAL,
    /// customer change, line void in payment state, member card swipe), so subscribers must be idempotent.
    /// </summary>
    [IntegrationEvent(false, false)]
    internal procedure OnAfterProcessAddBenefits(var POSTransaction: Record "LSC POS Transaction"; var TempOfferedBenefits: Record "LSC Trans. Disc. Benefit Entry" temporary; var TransactionContext: Record "LSC POS Transaction Context"; BenefitsOffered: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeProcessAddBenefitsEx(var TransBenefitCollectBuffer: Record "LSC Trans. Disc. Benefit Entry" temporary; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterProcessAddBenefitsEx(var TransBenefitCollectBuffer: Record "LSC Trans. Disc. Benefit Entry" temporary; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(true, false)]
    internal procedure OnBeforeCreatingItemLineProcessAddBenefitsEx(POSTransaction: Record "LSC POS Transaction"; var TransBenefitCollectBuffer: Record "LSC Trans. Disc. Benefit Entry"; CurrValCode: Code[10]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeSetState(var Rec: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeRefundLookup(var RefundTransaction: Record "LSC Transaction Header"; TransactionHeader: Record "LSC Transaction Header"; var IsHandled: Boolean; var LookupID: Code[20])
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeSetCurrentLine(var NLine: Record "LSC POS Trans. Line"; pLineNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeEditMemberContactOK(pCloseCommand: Text; pMemberCardNo: Text; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeProcessLookupResult(LookupIDandFilter: Text; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterKeyboardTriggerToProcess(InputValue: Text; KeyboardTriggerToProcess: Integer; var Rec: Record "LSC POS Transaction"; var IsHandled: Boolean; ResultOk: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeProcessKeyBoardResult(Payload: Text; InputValue: Text; ResultOK: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCheckVATSetups(POSTransaction: Record "LSC POS Transaction"; Item: Record Item; var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;

    [Obsolete('Use OnBeforeCurrencySetOnTransactionTenderedV2 instead.', '29.0')]
    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCurrencySetOnTransactionTendered(var POSTransaction: Record "LSC POS Transaction"; var LastCurrencyCode: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCurrencySetOnTransactionTenderedV2(var POSTransaction: Record "LSC POS Transaction"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeTempPOSTransInsert(var tmpPOSTrans: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeProcessSalesPerson(FunctionSetup: Record "LSC POS Command"; Info: Record "LSC Infocode"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCouponCodeNextItem(var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterCouponTenderType(TenderTypeTable: Record "LSC Tender Type Setup"; CurrInput: Text; var CouponTenderType: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCalcAmountInCurrency_OnCurrencyKeyPressed(CurrCode: Code[10]; CurrencyRoundingDirection: Text; Currency: Record Currency; var POSTransaction: Record "LSC POS Transaction"; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeValidateTender_OnCurrencyKeyPressed(TenderType: Record "LSC Tender Type"; var POSTransaction: Record "LSC POS Transaction"; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterTenderCheckLoyalty_OnCurrencyKeyPressed(var POSTransaction: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterCalcPaymentAmount_OnCurrencyKeyPressed(var POSTransaction: Record "LSC POS Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeOnCustomerOrderDeposit(var Rec: Record "LSC POS Transaction"; var CurrInput: Text; var CustomerOrderHeader: Record "LSC Customer Order Header" temporary; var RemainingAmount: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnRunCommandTarePressed(var TransactionContext: Record "LSC POS Transaction Context"; var ShouldHandleTare: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnNextItemPhaseBeforeSetReScaling(var ShouldSetReScaling: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterProcessLinePreTotal_OnLineDiscOffer(Rec: Record "LSC POS Transaction"; LineRec: Record "LSC POS Trans. Line"; Dec: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterMultiplyWith_OnTotalPressed(Rec: Record "LSC POS Transaction"; var TransactionContext: Record "LSC POS Transaction Context")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeProcessCouponV3(var ErrorMsg: Text[250]; ScannedCouponCode: Code[22]; pLineRec: Record "LSC POS Trans. Line"; CouponCodeNextItem: Code[22]; var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterSetCurrInput_OnProcessMSRInput(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var TransactionContext: Record "LSC POS Transaction Context"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterCheckDrawersToOpen(POSTransaction: Record "LSC POS Transaction"; var POSTransPostingStateTmp: Record "LSC POS Trans. Posting State" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterSetVariantCode_OnItemLine(var POSTransaction: Record "LSC POS Transaction"; var POSTransLine: Record "LSC POS Trans. Line"; var NewLine: Record "LSC POS Trans. Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeShowPrinterError_OnIsPrinterActive(var ShowError: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeRequestCOPreAuthTenderConversion(var POSTransaction: Record "LSC POS Transaction"; var COHeaderTemp: Record "LSC Customer Order Header" temporary; var Skip: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterInsertCOPreAuthTenderLine(var POSTransLine: Record "LSC POS Trans. Line"; DocumentID: Code[20])
    begin
    end;
}
