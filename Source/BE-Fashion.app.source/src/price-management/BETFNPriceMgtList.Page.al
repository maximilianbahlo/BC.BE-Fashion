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
    CardPageId = "BET FN Price Mgt";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Price Mgt Header";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control5079210)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description';
                }
                field("Reduction Date"; Rec."Reduction Date")
                {
                    ToolTip = 'Specifies the Reduction Date.';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the Status.';
                    Editable = false;
                    Visible = StatusVisible;
                }
                field("Created by User"; Rec."Created by User")
                {
                    ToolTip = 'Specifies the creating user.';
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ToolTip = 'Specifies the Creation Date.';
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field("Expected Reduction Amount"; Rec."Expected Reduction Amount")
                {
                    ToolTip = 'Specifies the Expected Reduction Amount.';
                }
                field("Expected Quantity"; Rec."Expected Quantity")
                {
                    ToolTip = 'Specifies the Expected Quantity.';
                }
                field("Expected Inventory Sales Value"; Rec."Expected Inventory Sales Value")
                {
                    ToolTip = 'Specifies the Expected Inventory Sales Value.';
                    Visible = ExpectedInventorySalesValueVisible;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079201; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group("Price Management")
            {
                Caption = 'Price Management';
                action("Detail Lines")
                {
                    Caption = 'Detail Lines';
                    Tooltip = 'Shows Detail Lines.';
                    Image = AllLines;
                    RunObject = page "BET FN Price Mgt Dtl Lns";
                    RunPageLink = "Document No." = field("No.");
                    ShortcutKey = 'Ctrl+F5';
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
        CreatedByUserVisible: Boolean;
        CreationDateVisible: Boolean;
        ExpectedInventorySalesValueVisible: Boolean;
        StatusVisible: Boolean;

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

