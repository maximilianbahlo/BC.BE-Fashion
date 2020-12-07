/// <summary>
/// [distribution]
/// Modules: 
/// </summary>
page 5079295 "BET FN Distribution Shipment D"
{
    // BEDAV DAN #790 12.12.2016 Optimierung Modul

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Distribution Shipment Date';
    PageType = Worksheet;
    PopulateAllFields = true;
    SourceTable = "BET FN Distribution Hdr Sale";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                Editable = false;
                field("Sell-to Customer No."; "Sell-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer No.';
                }
                field("Sell-to Customer Name"; "Sell-to Customer Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer Name.';
                }
                field("Document Type"; "Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Type.';
                }
                field("Document No."; "Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Item Description"; "Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Colour Description"; "Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
            }
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                    Editable = false;
                }
                field("Orders created"; "Orders created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Orders created.';
                }
                field("Shipment Date"; "Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date.';
                    Style = Strong;
                    StyleExpr = TRUE;
                }
                field("Item Allocation Type"; "Item Allocation Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Allocation Type.';
                    Style = Strong;
                    StyleExpr = TRUE;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("&Input Quantities")
            {
                ApplicationArea = All;
                Caption = '&Input Quantities';
                Tooltip = '&Input Quantities';
                Image = EditLines;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    DistribHead_LT: Record "BET FN Distribution Hdr Sale";
                    DistributionLine_LT: Record "BET FN Distribution Line Sale";
                    EnterFirstErr: Label 'Please enter a %1 in the line first.', Comment = '%1';
                begin
                    // BEDAV DAN #790 12.12.16..
                    if "Shipment Date" = 0D then
                        Error(EnterFirstErr, FieldCaption("Shipment Date"));
                    //TESTFIELD("Shipment Date");
                    // ..BEDAV DAN #790 12.12.16
                    case "Item Allocation Type" of
                        "Item Allocation Type"::Size, "Item Allocation Type"::Lot:
                            begin
                                // Initialisieren des Verteilers, wenn keine Zeilen vorhanden sind
                                DistributionLine_LT.Reset();
                                DistributionLine_LT.SetRange("Distribution No.", "No.");
                                if DistributionLine_LT.IsEmpty() then begin
                                    case "Item Allocation Type" of
                                        "Item Allocation Type"::Size:
                                            CreateDistributionTypeSize(Rec);
                                        "Item Allocation Type"::Lot:
                                            CreateDistributionTypeLot(Rec);
                                    end;
                                    Commit();
                                end;
                                // Anzeige des Verteilers
                                DistribHead_LT.Reset();
                                FilterGroup(2);
                                DistribHead_LT.SetRange(DistribHead_LT."No.", "No.");
                                FilterGroup(0);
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
                    //         DistributionBranch_LP.SETTABLEVIEW(SalesLine_LT);

                    //         DistributionLine_LT.Reset();
                    //         DistributionLine_LT.SetRange("Distribution No.","No.");
                    //         IF DistributionLine_LT.IsEmpty() THEN
                    //           CreateDistributionTypeSize(Rec);

                    //         DistributionBranch_LP.Run();
                    //         */
                    //     end;
                    end;

                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        if "Item No." <> '' then
            CalcFields("Sell-to Customer Name", "Item Description", "Colour Description");
    end;
}

