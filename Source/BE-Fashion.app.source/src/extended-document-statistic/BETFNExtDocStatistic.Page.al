/// <summary>
/// Page BET FN Ext. Doc. Statistic (ID 5594135).
/// </summary>
page 5594135 "BET FN Ext. Doc. Statistic"
{
    // version FN,EDS

    Caption = 'Extended Document Statistic';
    DeleteAllowed = false;
    InsertAllowed = false;
    LinksAllowed = false;
    PageType = Worksheet;
    ShowFilter = false;
    SourceTable = "BET FN Ext. Doc. Stat. Buffer";
    SourceTableTemporary = true;
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;

    layout
    {
        area(Content)
        {
            group(Control5079242)
            {
                ShowCaption = false;
                group(Control5079241)
                {
                    Caption = 'Filter';
                    field(ExtDocStatisticBuffer_GTSourceDocType; ExtDocStatisticBuffer_GT."Source Doc. Type")
                    {
                        Caption = 'Doc. Type';
                        ToolTip = 'Specifies the Doc. Type.';

                        trigger OnValidate()
                        begin
                            ExtDocStatisticBuffer_GT."Source Doc. No." := '';
                            DeleteTempRec();
                        end;
                    }
                    field(ExtDocStatisticBuffer_GTSourceDocNo; ExtDocStatisticBuffer_GT."Source Doc. No.")
                    {
                        Caption = 'Doc. No.';
                        ToolTip = 'Specifies the Doc. No..';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            PurchaseHeader_LT: Record "Purchase Header";
                            SalesHeader_LT: Record "Sales Header";
                        begin
                            case ExtDocStatisticBuffer_GT."Source Doc. Type" of
                                ExtDocStatisticBuffer_GT."Source Doc. Type"::"Purch. Invoice":
                                    if Page.RunModal(Page::"Purchase Invoices", PurchaseHeader_LT) = Action::LookupOK then begin
                                        ExtDocStatisticBuffer_GT."Source Doc. No." := PurchaseHeader_LT."No.";
                                        DeleteTempRec();
                                    end;
                                ExtDocStatisticBuffer_GT."Source Doc. Type"::"Purch. Cr. Memo":
                                    if Page.RunModal(Page::"Purchase Credit Memos", PurchaseHeader_LT) = Action::LookupOK then begin
                                        ExtDocStatisticBuffer_GT."Source Doc. No." := PurchaseHeader_LT."No.";
                                        DeleteTempRec();
                                    end;
                                ExtDocStatisticBuffer_GT."Source Doc. Type"::"Sales Invoice":
                                    if Page.RunModal(Page::"Sales Invoice List", SalesHeader_LT) = Action::LookupOK then begin
                                        ExtDocStatisticBuffer_GT."Source Doc. No." := SalesHeader_LT."No.";
                                        DeleteTempRec();
                                    end;
                                ExtDocStatisticBuffer_GT."Source Doc. Type"::"Sales Cr. Memo":
                                    if Page.RunModal(Page::"Sales Invoice List", SalesHeader_LT) = Action::LookupOK then begin
                                        ExtDocStatisticBuffer_GT."Source Doc. No." := SalesHeader_LT."No.";
                                        DeleteTempRec();
                                    end;
                                ExtDocStatisticBuffer_GT."Source Doc. Type"::"Sales Order":
                                    if Page.RunModal(Page::"Sales Order List", SalesHeader_LT) = Action::LookupOK then begin
                                        ExtDocStatisticBuffer_GT."Source Doc. No." := SalesHeader_LT."No.";
                                        DeleteTempRec();
                                    end;
                                ExtDocStatisticBuffer_GT."Source Doc. Type"::"Purch. Order":
                                    if Page.RunModal(Page::"Purchase Order List", PurchaseHeader_LT) = Action::LookupOK then begin
                                        ExtDocStatisticBuffer_GT."Source Doc. No." := PurchaseHeader_LT."No.";
                                        DeleteTempRec();
                                    end;
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            DeleteTempRec();
                        end;
                    }
                }
                group(Grouping)
                {
                    Caption = 'Grouping';
                    field(Groups_G1; Groups_G[1])
                    {
                        Caption = 'Group 1';
                        Importance = Promoted;
                        OptionCaption = ' ,Document,Location,Division,Main Waregroup,Item Category,Item,Colour,Date,Brand';
                        ToolTip = 'Specifies the Group 1.';

                        trigger OnValidate()
                        begin
                            DeleteTempRec();
                            SubCheckGrouping(Groups_G);
                        end;
                    }
                    field(Groups_G2; Groups_G[2])
                    {
                        Caption = 'Group 2';
                        Importance = Promoted;
                        OptionCaption = ' ,Document,Location,Division,Main Waregroup,Item Category,Item,Colour,Date,Brand';
                        ToolTip = 'Specifies the Group 2.';

                        trigger OnValidate()
                        begin
                            DeleteTempRec();
                            SubCheckGrouping(Groups_G);
                        end;
                    }
                    field(Groups_G3; Groups_G[3])
                    {
                        Caption = 'Group 3';
                        Importance = Promoted;
                        OptionCaption = ' ,Document,Location,Division,Main Waregroup,Item Category,Item,Colour,Date,Brand';
                        ToolTip = 'Specifies the Group 3.';

                        trigger OnValidate()
                        begin
                            DeleteTempRec();
                            SubCheckGrouping(Groups_G);
                        end;
                    }
                    field(Groups_G4; Groups_G[4])
                    {
                        Caption = 'Group 4';
                        Importance = Promoted;
                        OptionCaption = ' ,Document,Location,Division,Main Waregroup,Item Category,Item,Colour,Date,Brand';
                        ToolTip = 'Specifies the Group 4.';

                        trigger OnValidate()
                        begin
                            DeleteTempRec();
                            SubCheckGrouping(Groups_G);
                        end;
                    }
                    field(Groups_G5; Groups_G[5])
                    {
                        Caption = 'Group 5';
                        Importance = Promoted;
                        OptionCaption = ' ,Document,Location,Division,Main Waregroup,Item Category,Item,Colour,Date,Brand';
                        ToolTip = 'Specifies the Group 5.';

                        trigger OnValidate()
                        begin
                            DeleteTempRec();
                            SubCheckGrouping(Groups_G);
                        end;
                    }
                    field(Groups_G6; Groups_G[6])
                    {
                        Caption = 'Group 6';
                        OptionCaption = ' ,Document,Location,Division,Main Waregroup,Item Category,Item,Colour,Date,Brand';
                        ToolTip = 'Specifies the Group 6.';

                        trigger OnValidate()
                        begin
                            DeleteTempRec();
                            SubCheckGrouping(Groups_G);
                        end;
                    }
                }
            }
            repeater(Group)
            {
                Editable = false;
                FreezeColumn = Leveltext;
                IndentationColumn = Rec.Indentation;
                ShowAsTree = true;
                ShowCaption = false;
                field(Leveltext; Rec.Leveltext)
                {
                    ToolTip = 'Specifies the Level.';
                }
                field(CalculatePercentage2; CalculatePercentage())
                {
                    Caption = 'Share';
                    Editable = false;
                    ExtendedDatatype = Ratio;
                    MaxValue = 100;
                    MinValue = 0;
                    ToolTip = 'Specifies the Share.';
                }
                field(Quantity; Rec.Quantity)
                {
                    DecimalPlaces = 0 : 2;
                    ToolTip = 'Specifies the Quantity.';
                }
                field(Amount; Rec.Amount)
                {
                    ToolTip = 'Specifies the Amount.';
                }
                field(AmountInclVAT; Rec."Amount incl. VAT")
                {
                    Editable = false;
                    ToolTip = 'Specifies the Amount incl. VAT.';
                }
            }
            group(Totals)
            {
                Caption = 'Totals';
                grid(Control5079222)
                {
                    GridLayout = Columns;
                    group(Control5079221)
                    {
                        field(ItemLbl2; Item_Lbl)
                        {
                            Editable = false;
                            ShowCaption = false;
                            Style = StandardAccent;
                            StyleExpr = true;
                            ToolTip = 'Specifies the Item.';
                        }
                        field(MiscLbl2; Other_Lbl)
                        {
                            Editable = false;
                            ShowCaption = false;
                            ToolTip = 'Specifies the Other.';
                        }
                        field(TotalLbl2; Total_Lbl)
                        {
                            Editable = false;
                            ShowCaption = false;
                            Style = Strong;
                            StyleExpr = true;
                            ToolTip = 'Specifies the Total.';
                        }
                    }
                    group(Quantity_Grid)
                    {
                        Caption = 'Quantity';
                        field(ExtDocStatisticBuffer_GTTotalQtyItem; ExtDocStatisticBuffer_GT."Total Qty. Item")
                        {
                            Caption = 'Item';
                            DecimalPlaces = 0 : 2;
                            Editable = false;
                            ShowCaption = false;
                            Style = StandardAccent;
                            StyleExpr = true;
                            ToolTip = 'Specifies the Item.';
                        }
                        field(ExtDocStatisticBuffer_GTTotalQtyOther; ExtDocStatisticBuffer_GT."Total Qty. other")
                        {
                            Caption = 'Other';
                            DecimalPlaces = 0 : 2;
                            Editable = false;
                            ShowCaption = false;
                            StyleExpr = true;
                            ToolTip = 'Specifies the Other.';
                        }
                        field(ExtDocStatisticBuffer_GTTotalQtyDoc; ExtDocStatisticBuffer_GT."Total Qty. Doc.")
                        {
                            Caption = 'Total Document';
                            DecimalPlaces = 0 : 2;
                            Editable = false;
                            ShowCaption = false;
                            Style = Strong;
                            StyleExpr = true;
                            ToolTip = 'Specifies the Total Document.';
                        }
                    }
                    group(Amount_Grid)
                    {
                        Caption = 'Amount';
                        field(ExtDocStatisticBuffer_GTTotalAmtItem; ExtDocStatisticBuffer_GT."Total Amt. Item")
                        {
                            Editable = false;
                            ShowCaption = false;
                            Style = StandardAccent;
                            StyleExpr = true;
                            ToolTip = 'Specifies the Total Amount Item.';
                        }
                        field(ExtDocStatisticBuffer_GTTotalAmtOther; ExtDocStatisticBuffer_GT."Total Amt. other")
                        {
                            Editable = false;
                            ShowCaption = false;
                            StyleExpr = true;
                            ToolTip = 'Specifies the Total Amount other.';
                        }
                        field(ExtDocStatisticBuffer_GTTotalAmtDoc; ExtDocStatisticBuffer_GT."Total Amt. Doc.")
                        {
                            Editable = false;
                            ShowCaption = false;
                            Style = Strong;
                            StyleExpr = true;
                            ToolTip = 'Specifies the Total Amount Document.';
                        }
                    }
                    group(Amount_iV_Grid)
                    {
                        Caption = 'Amount incl. VAT';
                        field(ExtDocStatisticBuffer_GTTotalAmtVATItem; ExtDocStatisticBuffer_GT."Total Amt. VAT Item")
                        {
                            Editable = false;
                            ShowCaption = false;
                            Style = StandardAccent;
                            StyleExpr = true;
                            ToolTip = 'Specifies the Total Amount incl. VAT Item.';
                        }
                        field(ExtDocStatisticBuffer_GTTotalAmtVATOther; ExtDocStatisticBuffer_GT."Total Amt. VAT other")
                        {
                            Editable = false;
                            ShowCaption = false;
                            StyleExpr = true;
                            ToolTip = 'Specifies the Total Amount incl. VAT other.';
                        }
                        field(ExtDocStatisticBuffer_GTTotalAmtVATDoc; ExtDocStatisticBuffer_GT."Total Amt. VAT Doc.")
                        {
                            Editable = false;
                            ShowCaption = false;
                            Style = Strong;
                            StyleExpr = true;
                            ToolTip = 'Specifies the Total Amount incl. VAT Document.';
                        }
                    }
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Calculate2)
            {
                Caption = 'Calculate';
                Image = CalculateRegenerativePlan;
                ToolTip = 'Calculate.';

                trigger OnAction()
                begin
                    Calculate(Groups_G);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(Calculate2_Promoted; Calculate2)
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.GetDefaultGrouping(Groups_G);
        Calculate(Groups_G);
    end;

    var
        ExtDocStatisticBuffer_GT: Record "BET FN Ext. Doc. Stat. Buffer";
        Item_Lbl: Label 'Item';
        Other_Lbl: Label 'Other';
        Total_Lbl: Label 'Total Document';
        Groups_G: array[6] of Option " ",Document,Location,Division,"Main Waregroup","Item Category",Item,Colour,Date,Brand;

    local procedure Calculate(var Groups_P: array[6] of Option " ",Document,Location,Division,"Main Waregroup","Item Category",Item,Colour,Date,Brand)
    begin
        Rec.FillTempTable(ExtDocStatisticBuffer_GT, Rec, Groups_P, true);
        if Rec.FindSet() then
            CurrPage.Update(false);
    end;

    local procedure SubCheckGrouping(var Groups_P: array[6] of Option " ",Document,Location,Division,"Main Waregroup","Item Category",Item,Colour,Date,Brand)
    begin
        Rec.CheckGrouping(Groups_P);
    end;

    /// <summary>
    /// SetSourceDoc.
    /// </summary>
    /// <param name="SourceDocument_PT">Variant.</param>
    procedure SetSourceDoc(SourceDocument_PT: Variant)
    var
        PurchHeader_LT: Record "Purchase Header";
        SalesHeader_LT: Record "Sales Header";
        RecordRef_L: RecordRef;
    begin
        Clear(ExtDocStatisticBuffer_GT);
        if SourceDocument_PT.IsRecord then begin
            RecordRef_L.GetTable(SourceDocument_PT);
            case RecordRef_L.Number of
                36:
                    begin
                        RecordRef_L.SetTable(SalesHeader_LT);
                        case SalesHeader_LT."Document Type" of
                            SalesHeader_LT."Document Type"::Invoice:
                                begin
                                    ExtDocStatisticBuffer_GT."Source Doc. Type" := ExtDocStatisticBuffer_GT."Source Doc. Type"::"Sales Invoice";
                                    ExtDocStatisticBuffer_GT."Source Doc. No." := SalesHeader_LT."No.";
                                end;
                            SalesHeader_LT."Document Type"::"Credit Memo":
                                begin
                                    ExtDocStatisticBuffer_GT."Source Doc. Type" := ExtDocStatisticBuffer_GT."Source Doc. Type"::"Sales Cr. Memo";
                                    ExtDocStatisticBuffer_GT."Source Doc. No." := SalesHeader_LT."No.";
                                end;
                            SalesHeader_LT."Document Type"::Order:
                                begin
                                    ExtDocStatisticBuffer_GT."Source Doc. Type" := ExtDocStatisticBuffer_GT."Source Doc. Type"::"Sales Order";
                                    ExtDocStatisticBuffer_GT."Source Doc. No." := SalesHeader_LT."No.";
                                end;
                        end;
                    end;
                38:
                    begin
                        RecordRef_L.SetTable(PurchHeader_LT);
                        case PurchHeader_LT."Document Type" of
                            PurchHeader_LT."Document Type"::Invoice:
                                begin
                                    ExtDocStatisticBuffer_GT."Source Doc. Type" := ExtDocStatisticBuffer_GT."Source Doc. Type"::"Purch. Invoice";
                                    ExtDocStatisticBuffer_GT."Source Doc. No." := PurchHeader_LT."No.";
                                end;
                            PurchHeader_LT."Document Type"::"Credit Memo":
                                begin
                                    ExtDocStatisticBuffer_GT."Source Doc. Type" := ExtDocStatisticBuffer_GT."Source Doc. Type"::"Purch. Cr. Memo";
                                    ExtDocStatisticBuffer_GT."Source Doc. No." := PurchHeader_LT."No.";
                                end;
                            PurchHeader_LT."Document Type"::Order:
                                begin
                                    ExtDocStatisticBuffer_GT."Source Doc. Type" := ExtDocStatisticBuffer_GT."Source Doc. Type"::"Purch. Order";
                                    ExtDocStatisticBuffer_GT."Source Doc. No." := PurchHeader_LT."No.";
                                end;

                        end;
                    end;
            end;
        end;
    end;

    local procedure DeleteTempRec()
    begin
        Rec.Reset();
        Rec.DeleteAll();
        Rec.ClearSumBuffer(ExtDocStatisticBuffer_GT);
    end;

    local procedure CalculatePercentage(): Decimal
    var
        TempExtDocStatisticBuffer_LTT: Record "BET FN Ext. Doc. Stat. Buffer" temporary;
        RecRef_LRR: RecordRef;
        FieldRef_LFR: FieldRef;
        GroupedTotalQty_L: Decimal;
        Percentage_L: Decimal;
        GroupedByFieldNo_L: Integer;
        i: Integer;
    begin
        TempExtDocStatisticBuffer_LTT.Copy(Rec, true);

        RecRef_LRR.GetTable(Rec);
        for i := Rec.FieldNo("Group 1") to Rec.FieldNo("Group 6") do begin
            FieldRef_LFR := RecRef_LRR.Field(i);
            if Format(FieldRef_LFR.Value) <> '' then
                GroupedByFieldNo_L := i
            else
                i := Rec.FieldNo("Group 6");
        end;

        TempExtDocStatisticBuffer_LTT.Reset();
        TempExtDocStatisticBuffer_LTT.SetRange("Group 2", '');
        TempExtDocStatisticBuffer_LTT.SetRange("Group 3", '');
        TempExtDocStatisticBuffer_LTT.SetRange("Group 4", '');
        TempExtDocStatisticBuffer_LTT.SetRange("Group 5", '');
        TempExtDocStatisticBuffer_LTT.SetRange("Group 6", '');
        if GroupedByFieldNo_L > Rec.FieldNo("Group 1") then
            TempExtDocStatisticBuffer_LTT.SetRange("Group 1", Rec."Group 1");
        if GroupedByFieldNo_L > Rec.FieldNo("Group 2") then
            TempExtDocStatisticBuffer_LTT.SetRange("Group 2", Rec."Group 2");
        if GroupedByFieldNo_L > Rec.FieldNo("Group 3") then
            TempExtDocStatisticBuffer_LTT.SetRange("Group 3", Rec."Group 3");
        if GroupedByFieldNo_L > Rec.FieldNo("Group 4") then
            TempExtDocStatisticBuffer_LTT.SetRange("Group 4", Rec."Group 4");
        if GroupedByFieldNo_L > Rec.FieldNo("Group 5") then
            TempExtDocStatisticBuffer_LTT.SetRange("Group 5", Rec."Group 5");
        TempExtDocStatisticBuffer_LTT.CalcSums(Quantity);
        GroupedTotalQty_L := TempExtDocStatisticBuffer_LTT.Quantity;

        if GroupedTotalQty_L <> 0 then
            Percentage_L := (Rec.Quantity / GroupedTotalQty_L) * 100;

        exit(Percentage_L);
    end;
}

