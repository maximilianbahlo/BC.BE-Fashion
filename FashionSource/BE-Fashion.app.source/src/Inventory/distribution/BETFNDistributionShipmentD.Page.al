/// <summary>
/// [distribution]
/// Modules: 
/// </summary>
page 5079295 "BET FN Distribution Shipment D"
{

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Distribution Shipment Date';
    PageType = Worksheet;
    PopulateAllFields = true;
    SourceTable = "BET FN Distribution Hdr Sale";
    Extensible = true;
    Permissions = tabledata "BET FN Distribution Hdr Sale" = r,
                      tabledata "BET FN Distribution Line Sale" = r;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                Editable = false;
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                }
                field("Sell-to Customer Name"; Rec."Sell-to Customer Name")
                {
                }
                field("Document Type"; Rec."Document Type")
                {
                }
                field("Document No."; Rec."Document No.")
                {
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field("Item Description"; Rec."Item Description")
                {
                }
                field("Size Run"; Rec."Size Run")
                {
                }
                field(Colour; Rec.Colour)
                {
                }
                field("Colour Description"; Rec."Colour Description")
                {
                }
            }
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    Editable = false;
                }
                field("Orders created"; Rec."Orders created")
                {
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                    Style = Strong;
                    StyleExpr = true;
                }
                field("Item Allocation Type"; Rec."Item Allocation Type")
                {
                    Style = Strong;
                    StyleExpr = true;
                }
                field(Description; Rec.Description)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("&Input Quantities")
            {
                Caption = 'Input Quantities';
                ToolTip = 'Input Quantities';
                Image = EditLines;

                trigger OnAction()
                var
                    DistribHead_LT: Record "BET FN Distribution Hdr Sale";
                    DistributionLine_LT: Record "BET FN Distribution Line Sale";
                    EnterFirstErr: Label 'Please enter a %1 in the line first.', Comment = '%1';
                begin
                    if Rec."Shipment Date" = 0D then
                        Error(EnterFirstErr, Rec.FieldCaption("Shipment Date"));
                    //TestField("Shipment Date");
                    case Rec."Item Allocation Type" of
                        Rec."Item Allocation Type"::Size, Rec."Item Allocation Type"::Lot:
                            begin
                                // Initialisieren des Verteilers, wenn keine Zeilen vorhanden sind
                                DistributionLine_LT.Reset();
                                DistributionLine_LT.SetRange("Distribution No.", Rec."No.");
                                if DistributionLine_LT.IsEmpty() then begin
                                    case Rec."Item Allocation Type" of
                                        Rec."Item Allocation Type"::Size:
                                            Rec.CreateDistributionTypeSize(Rec);
                                        Rec."Item Allocation Type"::Lot:
                                            Rec.CreateDistributionTypeLot(Rec);
                                    end;
                                    Commit(); // persist the generated distribution lines before reopening the distribution card
                                end;
                                // Anzeige des Verteilers
                                DistribHead_LT.Reset();
                                Rec.FilterGroup(2);
                                DistribHead_LT.SetRange(DistribHead_LT."No.", Rec."No.");
                                Rec.FilterGroup(0);
                                Page.RunModal(Page::"BET FN Distribution Order", DistribHead_LT);
                            end;
                    // "Item Allocation Type"::Branch:
                    //     begin
                    //         /*
                    //         Clear(DistributionBranch_LP);
                    //         SalesLine_LT.Reset();
                    //         SalesLine_LT.SetRange("Document Type","Document Type");
                    //         SalesLine_LT.SetRange("Document No.","Document No.");
                    //         SalesLine_LT.SetRange(Type,SalesLine_LT.Type::Item);
                    //         SalesLine_LT.SetRange(Colour,Colour);
                    //         SalesLine_LT.SetRange("Size Run","Size Run");
                    //         DistributionBranch_LP.GetDistributionHeader(Rec);
                    //         DistributionBranch_LP.SetTableView(SalesLine_LT);

                    //         DistributionLine_LT.Reset();
                    //         DistributionLine_LT.SetRange("Distribution No.","No.");
                    //         if DistributionLine_LT.IsEmpty() then
                    //           CreateDistributionTypeSize(Rec);

                    //         DistributionBranch_LP.Run();
                    //         */
                    //     end;
                    end;

                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("&Input Quantities_Promoted"; "&Input Quantities")
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        if Rec."Item No." <> '' then
            Rec.CalcFields("Sell-to Customer Name", "Item Description", "Colour Description");
    end;
}

