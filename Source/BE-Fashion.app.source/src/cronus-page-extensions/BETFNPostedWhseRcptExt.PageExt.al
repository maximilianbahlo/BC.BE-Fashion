/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407824 "BET FN Posted Whse Rcpt Ext" extends "Posted Whse. Receipt"
{
    layout
    {
        modify(General)
        {
            Editable = false;
        }

        addafter("Bin Code")
        {
            field("Destination Type"; Rec."BET FN Destination Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Destination Type.';
            }
            field("Destination No."; Rec."BET FN Destination No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Destination No.';
            }
            field("Destination Name"; Rec."BET FN Destination Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Destination Name.';
            }
        }

        addafter("Document Status")
        {
            field("Advice Created"; Rec."BET FN Advice Created")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the advice doument is created.';
                Editable = false;
            }
            field("Advice Created Date"; Rec."BET FN Advice Created Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the creation date of the advice document.';
                Editable = false;
            }
            field("Advice No."; Rec."BET FN Advice No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Advice No.';
                Editable = false;
            }
        }

        addafter(PostedWhseRcptLines)
        {
            group("Advice Information")
            {
                Caption = 'Advice Information';
                Editable = false;
                field("Transport Method"; Rec."BET FN Transport Method")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transport Method.';
                    Importance = Promoted;
                }
                field("Transport Method Desc."; Rec."BET FN Transport Method Desc")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description of the Transport Method.';
                }
                field("Transport Reference"; Rec."BET FN Transport Reference")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transport Reference.';
                    Importance = Promoted;
                }
                field("Est. Time of Departure ETD"; Rec."BET FN Estimated Time Of Dep")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Est. Time of Departure ETD".';
                }
                field("Port of Departure"; Rec."BET FN Port Of Departure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Port of Departure.';
                }
                field("Estimated Time of Arrival ETA"; Rec."BET FN Estimated Time Of Arriv")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Estimated Time of Arrival ETA".';
                }
                field("Expected Receipt Date"; Rec."BET FN Expected Receipt Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Receipt Date.';
                }
                field("Port of Arrival"; Rec."BET FN Port Of Arrival")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Port of Arrival.';
                }
                field("Bill of Lading No."; Rec."BET FN Bill Of Freight No")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill of Lading No.';
                    Importance = Promoted;
                }
                field("Container Type"; Rec."BET FN Container Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Container Type.';
                    Importance = Promoted;
                }
                field("Container No."; Rec."BET FN Container No")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Container No.';
                    Importance = Promoted;
                }
                field("No. of Boxes"; Rec."BET FN No Of Boxes")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Boxes.';
                }
                field("Type of shipment"; Rec."BET FN Type Of Shipment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type of shipment.';
                }
                field("Unit Volume"; Rec."BET FN Unit Volume")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Volume.';
                }
                field(Weight; Rec."BET FN Weight")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Weight.';
                }
                field("Customs Registration No."; Rec."BET FN Customers Regn No")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customs Registration No.';
                }
            }
        }

        addfirst(factboxes)
        {
            part(Control5079207; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                Provider = PostedWhseRcptLines;
                SubPageLink = "No." = FIELD("No.");
                Visible = true;
            }
            part(Control5079209; "Item Replenishment FactBox")
            {
                ApplicationArea = All;
                Provider = PostedWhseRcptLines;
                SubPageLink = "No." = FIELD("No.");
                Visible = true;
            }
        }
    }

    actions
    {
        modify(List)
        {
            ShortcutKey = 'Shift+Ctrl+L';
        }

        addafter(List)
        {
            action("BET FN Statistics")
            {
                ApplicationArea = All;
                Caption = 'Statistics';
                Tooltip = 'Statistics';
                Image = Statistics;
                Promoted = true;
                PromotedCategory = Process;
                ShortCutKey = 'F7';

                trigger OnAction()
                var
                    WhseDocStatisticsFcts_LC: Codeunit "BET FN Whse Doc Stats Funcs";
                begin
                    WhseDocStatisticsFcts_LC.ShowStatistics(Rec);
                end;
            }
        }

        addafter("Registered Put-away Lines")
        {
            action("Qualitätskontrollen")
            {
                ApplicationArea = All;
                Caption = 'Qualitätskontrollen';
                Tooltip = 'Qualitätskontrollen';
                Image = Documents;
                RunObject = Page "BET FN Quality Checksum";
                RunPageLink = "Posted Whse. Receipt No." = FIELD("No.");
            }
        }

        addafter("&Receipt")
        {
            group("&Distribute")
            {
                Caption = '&Distribute';
                action("BET FN &Distribute By Branch")
                {
                    ApplicationArea = All;
                    Caption = '&Distribute by Branches';
                    Tooltip = '&Distribute by Branches';
                    Image = OrderTracking;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        ItemDistributionMgt_LC: Codeunit "BET FN Item Distribution Mgt";
                    begin
                        // beterna KWE 24.07.2019 ...
                        Clear(ItemDistributionMgt_LC);
                        ItemDistributionMgt_LC.ShowItemDistributionList(Rec);
                        // ... beterna KWE 24.07.2019
                    end;
                }
            }
        }

        addafter("Create Put-away")
        {
            action("BET FN Create Advice")
            {
                ApplicationArea = All;
                Caption = 'Create Advice';
                Tooltip = 'Create Advice';
                Description = 'FN';
                Image = CreateDocument;

                trigger OnAction()
                var
                    AdviceMgt_LC: Codeunit "BET FN Advice Mgt";
                begin
                    Clear(AdviceMgt_LC);
                    AdviceMgt_LC.CreateAdvDocFromPostedWhseRcpt(Rec."No.");
                end;
            }
            action("BET FN Recreating QS")
            {
                ApplicationArea = All;
                Caption = 'Recreating QS';
                Tooltip = 'Recreating QS';
                Image = Refresh;

                trigger OnAction()
                var
                    WhseReceiptQualityMgt_LC: Codeunit "BET FN Warehouse Rcpt Qlty Mgt";
                begin
                    //BEDAV bf SF 06.06.16...
                    Clear(WhseReceiptQualityMgt_LC);
                    WhseReceiptQualityMgt_LC.CreateManuallyQualityCheckDocument(Rec)
                    //...BEDAV bf SF 06.06.16
                end;
            }
        }
    }
}
