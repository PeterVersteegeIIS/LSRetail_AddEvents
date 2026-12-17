page 10000713 "LSC Toplist Pie Chart"
{
    ApplicationArea = All;
    Caption = 'Toplist Pie Chart';
    Editable = false;
    PageType = Card;
    SourceTable = "Business Chart Buffer";

    layout
    {
        area(content)
        {
            usercontrol(Chart; BusinessChart)
            {
                trigger AddInReady()
                begin
                    UpdateChart();
                end;
            }
        }
    }

    actions
    {
        area(processing)
        {
        }
    }

    var
        ToplistTmp: Record "LSC Toplist Work Table" temporary;
        DateFilter: Text;
        TimeFilter: Text;
        TotalSales: Decimal;
        Text000: Label 'MISSING';
        Text001: Label 'Toplist Pie Chart %1 by %2 %3 %4';
        Text002: Label 'OTHER';

    local procedure UpdateChart()
    begin
        Rec.Initialize();
        UpdateData();
        Rec.UpdateChart(CurrPage.Chart);
    end;

    procedure LoadData(var pToplist: Record "LSC Toplist Work Table" temporary; pDateFilter: Text; pTimeFilter: Text)
    var
        Handled: Boolean;
    begin
        DateFilter := pDateFilter;
        TimeFilter := pTimeFilter;

        //Copy Sales data
        if pToplist.FindSet() then
            repeat
                ToplistTmp := pToplist;
                ToplistTmp.Insert();
            until pToplist.Next() = 0;

        ToplistTmp.Copy(pToplist, false);  //Copy keys and filters
        if CopyStr(ToplistTmp.CurrentKey, 1, 4) = 'Type' then
            ToplistTmp.SetCurrentKey(Amount);
        ToplistTmp.Ascending(false);

        case ToplistTmp.CurrentKey of
            'Amount':
                begin
                    pToplist.CalcSums(Amount);
                    TotalSales := pToplist.Amount;
                end;
            'Discount Amount':
                begin
                    pToplist.CalcSums("Discount Amount");
                    TotalSales := pToplist."Discount Amount";
                end;
            'Cost Amount':
                begin
                    pToplist.CalcSums("Cost Amount");
                    TotalSales := pToplist."Cost Amount";
                end;
            'Qty.':
                begin
                    pToplist.CalcSums("Qty.");
                    TotalSales := pToplist."Qty.";
                end;
            'Profit':
                begin
                    pToplist.CalcSums(Profit);
                    TotalSales := pToplist.Profit;
                end;
            else begin
                OnLoadDataCustomAmount(ToplistTmp.CurrentKey, pToplist, TotalSales, Handled);
                if not Handled then begin
                    pToplist.CalcSums(Amount);
                    TotalSales := pToplist.Amount;
                end;
            end;
        end;

        CurrPage.Caption := StrSubstNo(Text001, ToplistTmp.CurrentKey, Format(ToplistTmp.Type), pDateFilter, pTimeFilter);
    end;

    local procedure UpdateData()
    var
        TotalSalesDisplayed: Decimal;
        tmpAmount: Decimal;
        i: Integer;
        j: Integer;
        MaxColumns: Integer;
        EndLoop: Boolean;
        Handled: Boolean;
        HandledFillAmount: Boolean;
    begin
        MaxColumns := 5;
        OnBeforeUpdateData(MaxColumns);
        Rec.SetXAxis(Format(ToplistTmp.Type) + ' ', Rec."Data Type"::String);

        j := 0;
        i := 0;
        if ToplistTmp.FindSet() then
            repeat
                tmpAmount := 0;
                if j = 0 then
                    Rec.AddMeasure(ToplistTmp.CurrentKey, 0, Rec."Data Type"::Decimal, Rec."Chart Type"::Pie.AsInteger());
                if ToplistTmp."No." = '' then
                    Rec.AddColumn(Text000)
                else
                    Rec.AddColumn(ToplistTmp."No.");
                case ToplistTmp.CurrentKey of
                    'Amount':
                        tmpAmount := ToplistTmp.Amount;
                    'Discount Amount':
                        tmpAmount := ToplistTmp."Discount Amount";
                    'Cost Amount':
                        tmpAmount := ToplistTmp."Cost Amount";
                    'Qty.':
                        tmpAmount := ToplistTmp."Qty.";
                    'Profit':
                        tmpAmount := ToplistTmp.Profit;
                    else begin
                        OnFillTmpAmount(ToplistTmp, tmpAmount, HandledFillAmount);
                        if not HandledFillAmount then
                            tmpAmount := ToplistTmp.Amount;
                    end;
                end;
                Rec.SetValueByIndex(i, j, tmpAmount);
                j += 1;
                TotalSalesDisplayed += tmpAmount;
                if ToplistTmp.Next() = 0 then
                    EndLoop := true;
                if j >= MaxColumns then
                    EndLoop := true;
            until (EndLoop);

        if Abs(TotalSales - TotalSalesDisplayed) > 1 then begin
            OnBeforeAddColumnOTHER(TotalSales, TotalSalesDisplayed, Handled);

            OnBeforeAddColumnOTHER2(TopListTmp, TotalSales, TotalSalesDisplayed, Handled);

            if not Handled then begin
                Rec.AddColumn(Text002);
                Rec.SetValueByIndex(i, j, TotalSales - TotalSalesDisplayed);
            end;
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdateData(var MaxColumns: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeAddColumnOTHER(var TotalSales: Decimal; var TotalSalesDisplayed: Decimal; var Handled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeAddColumnOTHER2(var Toplist: Record "LSC Toplist Work Table" temporary; var TotalSales: Decimal; var TotalSalesDisplayed: Decimal; var Handled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnLoadDataCustomAmount(Currentkey: Text; Toplist: Record "LSC Toplist Work Table"; var TotalSales: Decimal; var Handled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnFillTmpAmount(Toplist: Record "LSC Toplist Work Table"; var Amount: Decimal; var Handled: Boolean)
    begin
    end;
}

