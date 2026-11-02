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
            }
            field("BET FN Destination No"; Rec."BET FN Destination No")
            {
                ApplicationArea = All;
            }
            field("BET FN Destination Name"; Rec."BET FN Destination Name")
            {
                ApplicationArea = All;
                Importance = Additional;
            }
        }

        addafter(General)
        {
            group("BET FN Advice Information")
            {
                Caption = 'Advice Information';
                Editable = false;

                field("BET FN Advice Created"; Rec."BET FN Advice Created")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("BET FN Advice Created Date"; Rec."BET FN Advice Created Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("BET FN Advice No"; Rec."BET FN Advice No")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("BET FN Transport Method"; Rec."BET FN Transport Method")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("BET FN Transport Method Desc"; Rec."BET FN Transport Method Desc")
                {
                    ApplicationArea = All;
                    Importance = Additional;

                }
                field("BET FN Transport Reference"; Rec."BET FN Transport Reference")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("BET FN Estimated Time Of Dep"; Rec."BET FN Estimated Time Of Dep")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("BET FN Port Of Departure"; Rec."BET FN Port Of Departure")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("BET FN Estimated Time Of Arriv"; Rec."BET FN Estimated Time Of Arriv")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("BET FN Expected Receipt Date"; Rec."BET FN Expected Receipt Date")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("BET FN Port Of Arrival"; Rec."BET FN Port Of Arrival")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("BET FN Bill Of Freight No"; Rec."BET FN Bill of Lading No.")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("BET FN Container Type"; Rec."BET FN Container Type")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#47518. Pending removal - Reason: Replaced by "BET FN Container Type 2" with newly linked table "BET FN Container Type" to allow extensibility.';
                    ObsoleteTag = '27.4';
                    ApplicationArea = All;
                    Importance = Additional;
                    Visible = false;
                    Enabled = false;
                    Editable = false;
                }
                field("BET FN Container Type 2"; Rec."BET FN Container Type 2")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("BET FN Container No"; Rec."BET FN Container No")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("BET FN No Of Boxes"; Rec."BET FN No Of Boxes")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("BET FN Type Of Shipment"; Rec."BET FN Type Of Shipment")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("BET FN Unit Volume"; Rec."BET FN Unit Volume")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("BET FN Weight"; Rec."BET FN Weight")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("BET FN Customers Regn No"; Rec."BET FN Customers Regn No")
                {
                    ApplicationArea = All;
                    Importance = Additional;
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
                        Clear(ItemDistributionMgt_LC);
                        ItemDistributionMgt_LC.ShowItemDistributionList(Rec);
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
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#37888 Pending removal - Reason: This action is not used.';
                ObsoleteTag = '28.0';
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
                    Clear(WhseReceiptQualityMgt_LC);
                    WhseReceiptQualityMgt_LC.CreateManuallyQualityCheckDocument(Rec)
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
