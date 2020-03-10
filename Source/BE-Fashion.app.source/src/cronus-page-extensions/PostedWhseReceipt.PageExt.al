pageextension 5407824 "Posted Whse. Receipt Ext" extends "Posted Whse. Receipt"
{
    layout
    {
        modify(General)
        {
            Editable = false;
        }

        addafter("Bin Code")
        {
            field("Destination Type"; "Destination Type")
            {
            }
            field("Destination No."; "Destination No.")
            {
            }
            field("Destination Name"; "Destination Name")
            {
            }
        }

        addafter("Document Status")
        {
            field("Advice Created"; "Advice Created")
            {
                Editable = false;
            }
            field("Advice Created Date"; "Advice Created Date")
            {
                Editable = false;
            }
            field("Advice No."; "Advice No.")
            {
                Editable = false;
            }
        }

        addafter(PostedWhseRcptLines)
        {
            group("Advice Information")
            {
                Caption = 'Advice Information';
                Editable = false;
                field("Transport Method"; "Transport Method")
                {
                    Importance = Promoted;
                }
                field("Transport Method Desc."; "Transport Method Desc.")
                {
                }
                field("Transport Reference"; "Transport Reference")
                {
                    Importance = Promoted;
                }
                field("Est. Time of Departure ETD"; "Est. Time of Departure ETD")
                {
                }
                field("Port of Departure"; "Port of Departure")
                {
                }
                field("Estimated Time of Arrival ETA"; "Estimated Time of Arrival ETA")
                {
                }
                field("Expected Receipt Date"; "Expected Receipt Date")
                {
                }
                field("Port of Arrival"; "Port of Arrival")
                {
                }
                field("Bill of Lading No."; "Bill of Lading No.")
                {
                    Importance = Promoted;
                }
                field("Container Type"; "Container Type")
                {
                    Importance = Promoted;
                }
                field("Container No."; "Container No.")
                {
                    Importance = Promoted;
                }
                field("No. of Boxes"; "No. of Boxes")
                {
                }
                field("Type of shipment"; "Type of shipment")
                {
                }
                field("Unit Volume"; "Unit Volume")
                {
                }
                field(Weight; Weight)
                {
                }
                field("Customs Registration No."; "Customs Registration No.")
                {
                }
            }
        }

        addfirst(factboxes)
        {
            part(Control5079207; "Item Picture Part")
            {
                Provider = PostedWhseRcptLines;
                SubPageLink = "No." = FIELD("No.");
                Visible = true;
            }
            part(Control5079209; "Item Replenishment FactBox")
            {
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
            action(Statistics)
            {
                Caption = 'Statistics';
                Image = Statistics;
                Promoted = true;
                PromotedCategory = Process;
                ShortCutKey = 'F7';

                trigger OnAction()
                var
                    WhseDocStatisticsFcts_LC: Codeunit "Whse. Doc. Statistics Fcts.";
                begin
                    WhseDocStatisticsFcts_LC.ShowStatistics(Rec);
                end;
            }
        }

        addafter("Registered Put-away Lines")
        {
            action("Qualitätskontrollen")
            {
                Caption = 'Qualitätskontrollen';
                Image = Documents;
                RunObject = Page "Quality Checks";
                RunPageLink = "Posted Whse. Receipt No." = FIELD("No.");
            }
        }

        addafter("&Receipt")
        {
            group("&Distribute")
            {
                Caption = '&Distribute';
                action("&Distribute by Branches")
                {
                    Caption = '&Distribute by Branches';
                    Image = OrderTracking;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        ItemDistributionMgt_LC: Codeunit "Item Distribution Mgt.";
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
            action("Create Advice")
            {
                Caption = 'Create Advice';
                Description = 'FN';
                Image = CreateDocument;

                trigger OnAction()
                var
                    AdviceMgt_LC: Codeunit "Advice Mgt.";
                begin
                    Clear(AdviceMgt_LC);
                    AdviceMgt_LC.CreateAdvDocFromPostedWhseRcpt("No.");
                end;
            }
            action("Recreating QS")
            {
                Caption = 'Recreating QS';
                Image = Refresh;

                trigger OnAction()
                var
                    WhseReceiptQualityMgt_LC: Codeunit "Whse. Receipt Quality Mgt.";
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
