/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
page 5079251 "BET FN Price Mgt List"
{
    // BEDAV CZ Mai 2013 komplett überarbeitet
    // BEDAV USC 11.06.13 Anpassung für Entwicklungs-DB vorgenommen

    ApplicationArea = All;
    Caption = 'Price Managements';
    CardPageID = "BET FN Price Mgt";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Price Mgt Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control5079210)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Description"; Rec."Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description';
                }
                field("Reduction Date"; Rec."Reduction Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reduction Date.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                    Editable = false;
                    Visible = StatusVisible;
                }
                field("Created by User"; Rec."Created by User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creating user.';
                    Visible = CreatedByUserVisible;
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                    Visible = CreationDateVisible;
                }
                field("Expected Reduction Amount"; Rec."Expected Reduction Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Reduction Amount.';
                }
                field("Expected Quantity"; Rec."Expected Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Quantity.';
                }
                field("Expected Inventory Sales Value"; Rec."Expected Inventory Sales Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Inventory Sales Value.';
                    Visible = ExpectedInventorySalesValueVisible;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("Price Management")
            {
                Caption = 'Price Management';
                action("Detail Lines")
                {
                    ApplicationArea = All;
                    Caption = 'Detail Lines';
                    Tooltip = 'Detail Lines';
                    Image = AllLines;
                    RunObject = Page "BET FN Price Mgt Dtl Lns";
                    RunPageLink = "Document No." = FIELD("No.");
                    ShortCutKey = 'Ctrl+F5';
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Detail Lines_Promoted"; "Detail Lines")
                {
                }
            }
        }
    }

    var
        StatusVisible: Boolean;
        CreatedByUserVisible: Boolean;
        CreationDateVisible: Boolean;
        ExpectedInventorySalesValueVisible: Boolean;

    trigger OnOpenPage()
    begin
        SetTabletVisibility();
    end;

    local procedure SetTabletVisibility()
    begin
        if CurrentClientType() = ClientType::Tablet then begin
            StatusVisible := false;
            CreatedByUserVisible := false;
            CreationDateVisible := false;
            ExpectedInventorySalesValueVisible := false;
        end else begin
            StatusVisible := true;
            CreatedByUserVisible := true;
            CreationDateVisible := true;
            ExpectedInventorySalesValueVisible := true;
        end;
    end;
}

