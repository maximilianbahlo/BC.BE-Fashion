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
                }
                field(Description; Rec.Description)
                {
                }
                field("Reduction Date"; Rec."Reduction Date")
                {
                }
                field(Status; Rec.Status)
                {
                    Editable = false;
                    Visible = StatusVisible;
                }
                field("Created by User"; Rec."Created by User")
                {
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field("Expected Reduction Amount"; Rec."Expected Reduction Amount")
                {
                }
                field("Expected Quantity"; Rec."Expected Quantity")
                {
                }
                field("Expected Inventory Sales Value"; Rec."Expected Inventory Sales Value")
                {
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
            ExpectedInventorySalesValueVisible := false;
        end else begin
            StatusVisible := true;
            ExpectedInventorySalesValueVisible := true;
        end;
    end;
}

