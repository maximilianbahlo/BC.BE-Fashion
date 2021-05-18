/// <summary>
/// [restacking]
/// Modules: 
/// </summary>
report 5581070 "BET FN Item Restg Item Colours"
{
    Caption = 'Item Restacking Get Item Colours';
    ProcessingOnly = true;
    ShowPrintStatus = false;

    dataset
    {
        dataitem(Item; Item)
        {
            RequestFilterFields = "No.", "BET FN Brand", "BET FN Division";
            RequestFilterHeading = 'Item Filter';
            dataitem(BETFNColoursAssigned; "BET FN Colours Assigned")
            {
                DataItemLink = "Item No." = FIELD("No.");
                DataItemLinkReference = Item;
                RequestFilterFields = "Colour Code";
                RequestFilterHeading = 'Colour Filter';
                dataitem(BETFNSeasonColour; "BET FN Season Colour")
                {
                    DataItemLink = "Item No." = FIELD("Item No."), "Colour Code" = FIELD("Colour Code");
                    DataItemTableView = SORTING("Item No.", "Colour Code", "Season Code");
                }

                trigger OnAfterGetRecord()
                var
                    BETFNKeepInStockQties_LT: Record "BET FN Keep In Stock Qties";
                    BETFNItemRestgItemColour_LT: Record "BET FN Item Restg Item Colour";
                begin
                    if not RemindItemsWithKeepInStockQuantities_G then begin
                        BETFNKeepInStockQties_LT.Reset();
                        BETFNKeepInStockQties_LT.SetCurrentKey("Item No.", Colour, "Location Code");
                        BETFNKeepInStockQties_LT.SetRange("Item No.", BETFNColoursAssigned."Item No.");
                        BETFNKeepInStockQties_LT.SetRange(Colour, BETFNColoursAssigned."Colour Code");
                        if not BETFNKeepInStockQties_LT.IsEmpty() then
                            CurrReport.Skip();
                    end;

                    BETFNItemRestgItemColour_LT.Init();
                    BETFNItemRestgItemColour_LT."Document No." := BETFNItemRestgHeader_GT."No.";
                    BETFNItemRestgItemColour_LT."Item No." := BETFNColoursAssigned."Item No.";
                    BETFNItemRestgItemColour_LT.Colour := BETFNColoursAssigned."Colour Code";
                    BETFNItemRestgItemColour_LT.Insert(true);

                    CurrReport.Break();
                end;

                trigger OnPreDataItem()
                begin
                    if ItemFilter_G <> '' then
                        SetRange("Item No.", ItemFilter_G);

                    if ColourFilter_G <> '' then
                        SetRange("Colour Code", ColourFilter_G);
                end;
            }

            trigger OnAfterGetRecord()
            begin
                BETFNDialogMgt_GC.UpdateDialog(50);
            end;

            trigger OnPostDataItem()
            begin
                BETFNDialogMgt_GC.CloseDialog();
            end;

            trigger OnPreDataItem()
            begin
                BETFNDialogMgt_GC.OpenDialog(Count, GetItemColours_Lbl);
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field(RemindItemsWithKeepInStockQuantities; RemindItemsWithKeepInStockQuantities_G)
                    {
                        Caption = 'Remind Items With Keep In Stock Quantities';
                        Tooltip = 'Specifies the Remind Items With Keep In Stock Quantities';
                        ApplicationArea = All;
                    }
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPreReport()
    var
        BETFNItemRestgItemColour_LT: Record "BET FN Item Restg Item Colour";
    begin
        BETFNItemRestgItemColour_LT.Reset();
        BETFNItemRestgItemColour_LT.SetRange("Document No.", BETFNItemRestgHeader_GT."No.");
        if not BETFNItemRestgItemColour_LT.IsEmpty then begin
            if not Confirm(DeleteValues_Qst, true) then
                CurrReport.Quit();

            BETFNItemRestgItemColour_LT.DeleteAll(true);
        end;
    end;

    var
        BETFNItemRestgHeader_GT: Record "BET FN Item Restg Header";
        BETFNDialogMgt_GC: Codeunit "BET FN Dialog Mgt";
        GetItemColours_Lbl: Label 'Get Item Colours for Restacking:';
        DeleteValues_Qst: Label 'Item colours are still defined. The existing values will be deleted?';
        RemindItemsWithKeepInStockQuantities_G: Boolean;
        ItemFilter_G: Code[20];
        ColourFilter_G: Code[10];

    [Scope('OnPrem')]
    procedure SetRestackingHeader(BETFNItemRestgHeader_PT: Record "BET FN Item Restg Header")
    begin
        BETFNItemRestgHeader_GT.Get(BETFNItemRestgHeader_PT."No.");
    end;

    [Scope('OnPrem')]
    procedure SetItemColourFilter(ItemNo_P: Code[20]; Colour_P: Code[10])
    begin
        ItemFilter_G := ItemNo_P;
        ColourFilter_G := Colour_P;
    end;
}

