/// <summary>
/// [inventory-valuation]
/// Modules:
/// </summary>
page 5594085 "BET FN Inventory Val. Buffer"
{
    // version FN,LB

    Caption = 'Inventory Valuation Dyn. Statistics';
    DeleteAllowed = false;
    InsertAllowed = false;
    LinksAllowed = false;
    PageType = Worksheet;
    SourceTable = "BET FN Inventory Val. Buffer";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            group(Control5079240)
            {
                group(Control5079208)
                {
                    Caption = 'Filter';
                    field(InventoryValBuffer_GTTSourceDocType; TempInventoryValBuffer_GTT."Source Doc. Type")
                    {
                        Caption = 'Doc. Type';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Doc. Type.';

                        trigger OnValidate()
                        begin
                            TempInventoryValBuffer_GTT."Source Doc. No." := '';
                            DeleteTempRec();
                        end;
                    }
                    field(InventoryValBuffer_GTTSourceDocNo; TempInventoryValBuffer_GTT."Source Doc. No.")
                    {
                        Caption = 'Doc. No.';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Doc. No.';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            InventoryValHeader_LT: Record "BET FN Inventory Val. Header";
                        begin
                            case TempInventoryValBuffer_GTT."Source Doc. Type" of
                                Rec."Source Doc. Type"::"Inventory Valuation":
                                    if Page.RunModal(0, InventoryValHeader_LT) = Action::LookupOK then begin
                                        TempInventoryValBuffer_GTT."Source Doc. No." := InventoryValHeader_LT."No.";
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
                    field(Group1; Groups_G[1])
                    {
                        Caption = 'Group 1';
                        Importance = Promoted;
                        OptionCaption = ' ,Document,Season,Date,Location,Division,Main Waregroup,Item Category,Item,Colour,Brand,InventoryPostingGroup';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Group 1.';

                        trigger OnValidate()
                        begin
                            DeleteTempRec();
                            SubCheckGrouping(Groups_G);
                        end;
                    }
                    field(Group2; Groups_G[2])
                    {
                        Caption = 'Group 2';
                        Importance = Promoted;
                        OptionCaption = ' ,Document,Season,Date,Location,Division,Main Waregroup,Item Category,Item,Colour,Brand,InventoryPostingGroup';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Group 2.';

                        trigger OnValidate()
                        begin
                            DeleteTempRec();
                            SubCheckGrouping(Groups_G);
                        end;
                    }
                    field(Group3; Groups_G[3])
                    {
                        Caption = 'Group 3';
                        Importance = Promoted;
                        OptionCaption = ' ,Document,Season,Date,Location,Division,Main Waregroup,Item Category,Item,Colour,Brand,InventoryPostingGroup';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Group 3.';

                        trigger OnValidate()
                        begin
                            DeleteTempRec();
                            SubCheckGrouping(Groups_G);
                        end;
                    }
                    field(Group4; Groups_G[4])
                    {
                        Caption = 'Group 4';
                        Importance = Promoted;
                        OptionCaption = ' ,Document,Season,Date,Location,Division,Main Waregroup,Item Category,Item,Colour,Brand,InventoryPostingGroup';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Group 4.';

                        trigger OnValidate()
                        begin
                            DeleteTempRec();
                            SubCheckGrouping(Groups_G);
                        end;
                    }
                    field(Group5; Groups_G[5])
                    {
                        Caption = 'Group 5';
                        Importance = Promoted;
                        OptionCaption = ' ,Document,Season,Date,Location,Division,Main Waregroup,Item Category,Item,Colour,Brand,InventoryPostingGroup';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Group 5.';

                        trigger OnValidate()
                        begin
                            DeleteTempRec();
                            SubCheckGrouping(Groups_G);
                        end;
                    }
                    field(Group6; Groups_G[6])
                    {
                        Caption = 'Group 6';
                        OptionCaption = ' ,Document,Season,Date,Location,Division,Main Waregroup,Item Category,Item,Colour,Brand,InventoryPostingGroup';
                        ApplicationArea = All;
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
                IndentationColumn = Rec.Indentation;
                ShowAsTree = true;
                field(Leveltext; Rec.Leveltext)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Level.';
                }
                field(Inventory; Rec.Inventory)
                {
                    DecimalPlaces = 0 : 5;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Inventory.';
                }
                field(InventoryAmount; Rec."Inventory Amount")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Inventory Amount.';
                }
                field(DepreciationAmount; Rec."Depreciation Amount")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Depreciation Amount.';
                }
                field(Depreciation; Rec."Depreciation %")
                {
                    ExtendedDatatype = Ratio;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Depreciation %.';
                }
            }
            group(Totals)
            {
                Caption = 'Totals';
                grid(Control5079220)
                {
                    GridLayout = Columns;
                    group(Control5079219)
                    {
                        field(TotalLbl2; TotalLbl)
                        {
                            Editable = false;
                            Caption = 'Total Document';
                            ShowCaption = false;
                            Style = Strong;
                            StyleExpr = true;
                            ApplicationArea = All;
                            ToolTip = 'Specifies the Total Document.';
                        }
                    }
                    group(TotalInventory)
                    {
                        Caption = 'Total Inventory';
                        field(InventoryValBuffer_GTTTotalInventory; TempInventoryValBuffer_GTT."Total Inventory")
                        {
                            DecimalPlaces = 0 : 5;
                            Editable = false;
                            ShowCaption = false;
                            Style = StandardAccent;
                            StyleExpr = true;
                            ApplicationArea = All;
                            ToolTip = 'Specifies the Total Inventory.';
                        }
                    }
                    group(TotalInventoryAmount)
                    {
                        Caption = 'Total Inventory Amount';
                        field(InventoryValBuffer_GTTTotalInventoryAmount; TempInventoryValBuffer_GTT."Total Inventory Amount")
                        {
                            Editable = false;
                            ShowCaption = false;
                            StyleExpr = true;
                            ApplicationArea = All;
                            ToolTip = 'Specifies the Total Inventory Amount.';
                        }
                    }
                    group(TotalDepreciation)
                    {
                        Caption = 'Total Depreciation';
                        field(InventoryValBuffer_GTTTotalDepreciationAmount; TempInventoryValBuffer_GTT."Total Depreciation Amount")
                        {
                            Editable = false;
                            ShowCaption = false;
                            Style = Strong;
                            StyleExpr = true;
                            ApplicationArea = All;
                            ToolTip = 'Specifies the Total Depreciation Amount.';
                        }
                    }
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Calculate2)
            {
                Caption = 'Calculate';
                Image = CalculateRegenerativePlan;
                ApplicationArea = All;
                ToolTip = 'Calculate';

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

    trigger OnAfterGetRecord()
    begin
        Rec."Depreciation %" := Rec."Depreciation %" * 10000;
    end;

    trigger OnOpenPage()
    begin
        Rec.GetDefaultGrouping(Groups_G);
        Calculate(Groups_G);
    end;

    var
        TempInventoryValBuffer_GTT: Record "BET FN Inventory Val. Buffer" temporary;
        Groups_G: array[6] of Option " ",Document,Season,Date,Location,Division,"Main Waregroup","Item Category",Item,Colour,Brand,InventoryPostingGroup;
        TotalLbl: Label 'Total Document';

    local procedure Calculate(var Groups_P: array[6] of Option " ",Document,Season,Date,Location,Division,"Main Waregroup","Item Category",Item,Colour,Brand,InventoryPostingGroup)
    begin
        Rec.FillTempTable(TempInventoryValBuffer_GTT, Rec, Groups_P, true);
        if Rec.FindSet() then
            CurrPage.Update(false);
    end;

    local procedure SubCheckGrouping(var Groups_P: array[6] of Option " ",Document,Season,Date,Location,Division,"Main Waregroup","Item Category",Item,Colour,Brand,InventoryPostingGroup)
    begin
        Rec.CheckGrouping(Groups_P);
    end;

    procedure SetSourceDoc(SourceDocument_PT: Variant)
    var
        InventoryValHeader_LT: Record "BET FN Inventory Val. Header";
        RecordRef_L: RecordRef;
    begin
        Clear(TempInventoryValBuffer_GTT);
        if SourceDocument_PT.IsRecord then begin
            RecordRef_L.GetTable(SourceDocument_PT);
            case RecordRef_L.Number of
                Database::"BET FN Inventory Val. Header":
                    begin
                        RecordRef_L.SetTable(InventoryValHeader_LT);
                        TempInventoryValBuffer_GTT."Source Doc. Type" := TempInventoryValBuffer_GTT."Source Doc. Type"::"Inventory Valuation";
                        TempInventoryValBuffer_GTT."Source Doc. No." := InventoryValHeader_LT."No.";
                    end;
            end;
        end;
    end;

    local procedure DeleteTempRec()
    begin
        Rec.Reset();
        Rec.DeleteAll();
        Rec.ClearSumBuffer(TempInventoryValBuffer_GTT);
    end;
}

