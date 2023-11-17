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
            field("BET FN Destination Type"; Rec."BET FN Destination Type")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Destination Type.';
            }
            field("BET FN Destination No"; Rec."BET FN Destination No")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Destination No.';
            }
            field("BET FN Destination Name"; Rec."BET FN Destination Name")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Destination Name.';
            }
        }

        addafter("Document Status")
        {
            field("BET FN Advice Created"; Rec."BET FN Advice Created")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the advice doument is created.';
                Editable = false;
            }
            field("BET FN Advice Created Date"; Rec."BET FN Advice Created Date")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the creation date of the advice document.';
                Editable = false;
            }
            field("BET FN Advice No"; Rec."BET FN Advice No")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Advice No.';
                Editable = false;
            }
        }

        addafter(PostedWhseRcptLines)
        {
            group("BET FN Advice Information")
            {
                Caption = 'Advice Information';
                Editable = false;
                field("BET FN Transport Method"; Rec."BET FN Transport Method")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Transport Method.';
                    Importance = Promoted;
                }
                field("BET FN Transport Method Desc"; Rec."BET FN Transport Method Desc")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Description of the Transport Method.';
                }
                field("BET FN Transport Reference"; Rec."BET FN Transport Reference")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Transport Reference.';
                    Importance = Promoted;
                }
                field("BET FN Estimated Time Of Dep"; Rec."BET FN Estimated Time Of Dep")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the "Est. Time of Departure ETD".';
                }
                field("BET FN Port Of Departure"; Rec."BET FN Port Of Departure")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Port of Departure.';
                }
                field("BET FN Estimated Time Of Arriv"; Rec."BET FN Estimated Time Of Arriv")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the "Estimated Time of Arrival ETA".';
                }
                field("BET FN Expected Receipt Date"; Rec."BET FN Expected Receipt Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Expected Receipt Date.';
                }
                field("BET FN Port Of Arrival"; Rec."BET FN Port Of Arrival")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Port of Arrival.';
                }
                field("BET FN Bill Of Freight No"; Rec."BET FN Bill Of Freight No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Bill of Lading No.';
                    Importance = Promoted;
                }
                field("BET FN Container Type"; Rec."BET FN Container Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Container Type.';
                    Importance = Promoted;
                }
                field("BET FN Container No"; Rec."BET FN Container No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Container No.';
                    Importance = Promoted;
                }
                field("BET FN No Of Boxes"; Rec."BET FN No Of Boxes")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of Boxes.';
                }
                field("BET FN Type Of Shipment"; Rec."BET FN Type Of Shipment")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Type of shipment.';
                }
                field("BET FN Unit Volume"; Rec."BET FN Unit Volume")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Unit Volume.';
                }
                field("BET FN Weight"; Rec."BET FN Weight")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Weight.';
                }
                field("BET FN Customers Regn No"; Rec."BET FN Customers Regn No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Customs Registration No.';
                }
            }
        }

        addfirst(factboxes)
        {
            part("BET FN Item Picture Part"; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                Provider = PostedWhseRcptLines;
                SubPageLink = "No." = field("No.");
                Visible = not UseAssignedColours;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                ApplicationArea = All;
                Provider = PostedWhseRcptLines;
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = field("Item No."),
                              "Colour Code" = field("BET FN Colour");
            }
            part("BET FN Item Replenishment FactBox"; "Item Replenishment FactBox")
            {
                ApplicationArea = All;
                Provider = PostedWhseRcptLines;
                SubPageLink = "No." = field("No.");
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
                ToolTip = 'Statistics';
                Image = Statistics;
                ShortcutKey = 'F7';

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
            action("BET FN Quality Checks")
            {
                ApplicationArea = All;
                Caption = 'Quality Checks';
                ToolTip = 'Quality Checks';
                Image = Documents;
                RunObject = page "BET FN Quality Checksum";
                RunPageLink = "Posted Whse. Receipt No." = field("No.");
            }
        }

        addafter("&Receipt")
        {
            group("BET FN &Distribute")
            {
                Caption = 'Distribute';
                action("BET FN &Distribute By Branch")
                {
                    ApplicationArea = All;
                    Caption = 'Distribute by Branches';
                    ToolTip = 'Distribute by Branches';
                    Image = OrderTracking;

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
                ToolTip = 'Create Advice';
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
                ToolTip = 'Recreating QS';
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
        addlast(Category_Process)
        {
            actionref("BET FN Statistics_Promoted"; "BET FN Statistics")
            {
            }
            actionref("BET FN &Distribute By Branch_Promoted"; "BET FN &Distribute By Branch")
            {
            }
        }
    }

    trigger OnOpenPage()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        UseAssignedColours: Boolean;
}
