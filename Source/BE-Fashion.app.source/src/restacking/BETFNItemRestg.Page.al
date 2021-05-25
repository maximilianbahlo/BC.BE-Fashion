/// <summary>
/// [restacking]
/// Modules: 
/// </summary>
page 5581071 "BET FN Item Restg"
{
    Caption = 'Item Restacking';
    PageType = Document;
    SourceTable = "BET FN Item Restg Header";
    UsageCategory = Documents;
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No. field.';

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Description field.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Status field.';
                }
            }
            part(RestackingItemColours; "BET FN Item Restg Item Col Sub")
            {
                Caption = 'Item Colours';
                SubPageLink = "Document No." = FIELD("No.");
                ApplicationArea = All;
            }
            group("Base Datas")
            {
                Caption = 'Base Datas';
                Editable = Rec.Status <= 1;
                part("Give Away Locations"; "BET FN Item Restg From Loc Sub")
                {
                    Caption = 'Give Away Locations';
                    SubPageLink = "Document No." = FIELD("No.");
                    SubPageView = SORTING("Document No.");
                    ApplicationArea = All;
                }
                part("Receiving Locations"; "BET FN Item Restg To Loc Sub")
                {
                    Caption = 'Receiving Locations';
                    SubPageLink = "Document No." = FIELD("No.");
                    SubPageView = SORTING("Document No.");
                    ApplicationArea = All;
                }
            }
            part(BETFNItemRestgOutbndQtySub; "BET FN Item Restg OutbndQtySub")
            {
                Caption = 'Give Away Quantities';
                SubPageLink = "Document No." = FIELD("No.");
                ApplicationArea = All;
            }
            part(BETFNRestgInboundQtys; "BET FN Item Restg InbndQtySub")
            {
                Caption = 'Receiving Quantities';
                SubPageLink = "Document No." = FIELD("No.");
                ApplicationArea = All;
            }
            part(ScannRequest; "BET FN Item Restg Scan RqstSub")
            {
                Caption = 'Scan Requests';
                SubPageLink = "Document No." = FIELD("No.");
                SubPageView = SORTING("Document No.");
                ApplicationArea = All;
            }
            group("Calculation Filter")
            {
                Caption = 'Calculation Filter';
                group("Calculation Give Away Locations")
                {
                    Caption = 'Calculation Give Away Locations';
                    field("Receipt before Date"; Rec."Receipt before Date")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Receipt before Date field.';
                    }
                    field("Sales Rate lower then"; Rec."Sales Rate lower then")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Sales Rate lower then field.';

                    }
                    field("Starting Date Sales Rate"; Rec."Starting Date Sales Rate")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Starting Date Sales Rate field.';
                    }
                    field("Ending Date Sales Rate"; Rec."Ending Date Sales Rate")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Ending Date Sales Rate field.';
                    }
                    field("Item Colour Inv. lower then"; Rec."Item Colour Inv. lower then")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Inventory Item Colour lower then field.';
                    }
                    field("Item Colour Inv. greater then"; Rec."Item Colour Inv. greater then")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Inventory Item Colour greater then field.';
                    }
                }
                group("Calculation Receiving Locations")
                {
                    Caption = 'Calculation Receiving Locations';
                    field("Sales Rate greater then"; Rec."Sales Rate greater then")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Sales Rate greater then field.';
                    }
                }
            }
            group(Information)
            {
                field("Created Date"; Rec."Created Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Created Date field.';
                }
                field("Created Time"; Rec."Created Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Created Time field.';
                }
                field("Created by user"; Rec."Created by user")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Created by user field.';
                }
                field("Released Date"; Rec."Released Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Released Date field.';
                }
                field("Released Time"; Rec."Released Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Released Time field.';
                }
                field("Released by user"; Rec."Released by user")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Released by user field.';
                }
                field("Finished Date"; Rec."Finished Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Finished Date field.';
                }
                field("Finished Time"; Rec."Finished Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Finished Time field.';
                }
                field("Finished by user"; Rec."Finished by user")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Finished by user field.';
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action("Outbound Qty.")
            {
                Caption = 'Outbound Qty.';
                Image = Open;
                Promoted = true;
                PromotedCategory = "Report";
                ToolTip = 'Outbound Qty.';
                ApplicationArea = All;

                trigger OnAction()
                var
                    RestackingQuantityStatistics_LP: Page "BET FN Item Restg Qty Stats";
                begin
                    RestackingQuantityStatistics_LP.SetParameter(Rec."No.", true);
                    RestackingQuantityStatistics_LP.Run();
                end;
            }
            action("Inbound Qty.")
            {
                Caption = 'Inbound Qty.';
                Image = Closed;
                Promoted = true;
                PromotedCategory = "Report";
                ToolTip = 'Inbound Qty.';
                ApplicationArea = All;

                trigger OnAction()
                var
                    RestackingQuantityStatistics_LP: Page "BET FN Item Restg Qty Stats";
                begin
                    RestackingQuantityStatistics_LP.SetParameter(Rec."No.", false);
                    RestackingQuantityStatistics_LP.Run();
                end;
            }
        }
        area(processing)
        {
            group(Functions)
            {
                Caption = 'Functions';
                action(GetRestackingItemColours)
                {
                    Caption = '1. Get Item Colours';
                    Image = Category;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ToolTip = '1. Get Item Colours.';
                    ApplicationArea = All;

                    trigger OnAction()
                    var
                        BETFNItemRestgMgt_LC: Codeunit "BET FN Item Restg Mgt";
                    begin
                        Clear(BETFNItemRestgMgt_LC);
                        BETFNItemRestgMgt_LC.GetItemColours(Rec);
                    end;
                }
                action(CalculateOutboundQuantitiesAndDefineFromLocations)
                {
                    Caption = '2. Calculate Give Away Locations and Outbound Quantities';
                    Image = CalculateCrossDock;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ToolTip = '2. Calculate Give Away Locations and Outbound Quantities.';
                    ApplicationArea = All;

                    trigger OnAction()
                    var
                        BETFNItemRestgMgt_LC: Codeunit "BET FN Item Restg Mgt";
                    begin
                        Clear(BETFNItemRestgMgt_LC);
                        BETFNItemRestgMgt_LC.CalculateColourFromLocation(Rec);
                        CurrPage.BETFNItemRestgOutbndQtySub.PAGE.SetOnlyRelevant();
                    end;
                }
                action(GetReceivingLocations)
                {
                    Caption = '3. Get Receiving Locations';
                    Image = ReceiptLines;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ToolTip = '3. Get Receiving Locations';
                    ApplicationArea = All;

                    trigger OnAction()
                    var
                        BETFNItemRestgMgt_LC: Codeunit "BET FN Item Restg Mgt";
                    begin
                        Clear(BETFNItemRestgMgt_LC);
                        BETFNItemRestgMgt_LC.GetToLocations(Rec);
                    end;
                }
                action(CalculateInboundQuantities)
                {
                    Caption = '4. Calculate Inbound Quantities';
                    Image = CalculateConsumption;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ToolTip = '4. Calculate Inbound Quantities';
                    ApplicationArea = All;

                    trigger OnAction()
                    var
                        BETFNItemRestgMgt_LC: Codeunit "BET FN Item Restg Mgt";
                    begin
                        Clear(BETFNItemRestgMgt_LC);
                        BETFNItemRestgMgt_LC.GetInboundQty(Rec);
                    end;
                }
                action(ReleaseForScanning)
                {
                    Caption = '5. Release for Scanning';
                    Image = BarCode;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ToolTip = '5. Release for Scanning';
                    ApplicationArea = All;

                    trigger OnAction()
                    var
                        BETFNItemRestgMgt_LC: Codeunit "BET FN Item Restg Mgt";
                    begin
                        Clear(BETFNItemRestgMgt_LC);
                        BETFNItemRestgMgt_LC.ReleaseForScanning(Rec);
                    end;
                }
            }
        }
        area(reporting)
        {
            action("Print Scan Request for Locations")
            {
                Caption = 'Print Scan Request for Locations';
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;
                ToolTip = 'Print Scan Request for Locations';
                ApplicationArea = All;

                trigger OnAction()
                var
                    BETFNItemRestgScanRequest_LT: Record "BET FN Item Restg Scan Request";
                    BETFNItemRestgScanRequest_LR: Report "BET FN Item Restg Scan Request";
                begin
                    Rec.TestField(Status, Rec.Status::"Released for Scanning");
                    Clear(BETFNItemRestgScanRequest_LT);
                    Clear(BETFNItemRestgScanRequest_LR);
                    BETFNItemRestgScanRequest_LT.SetRange("Document No.", Rec."No.");
                    BETFNItemRestgScanRequest_LR.SetTableView(BETFNItemRestgScanRequest_LT);
                    BETFNItemRestgScanRequest_LR.RunModal();
                end;
            }
        }
    }
}

