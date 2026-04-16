/// <summary>
/// [collection]
/// Modules: 
/// </summary>
page 5138729 "BET FN Collection Ln Item Subp"
{
    Caption = 'Prototypes';
    PageType = ListPart;
    SourceTable = Item;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "Dimension" = r,
                      tabledata "Item" = r;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field(Division; Rec."BET FN Division")
                {
                    Visible = false;
                }
                field("Main Waregroup"; Rec."BET FN Main Waregroup")
                {
                    Visible = false;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ToolTip = 'Specifies the Item Category Code.';
                    Visible = false;
                }
                field("Model Status"; Rec."BET FN Model Status")
                {
                }
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                    Style = Strong;
                    StyleExpr = "No.Emphasize";

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        PageManagement: Codeunit "Page Management";
                    begin
                        Page.Run(PageManagement.GetDefaultLookupPageIDByVar(Rec));
                    end;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field(Season; Rec."BET FN Season")
                {
                }
                field("Target Group"; Rec."BET FN Target Group")
                {
                    Editable = false;
                }
                field("Price Level"; Rec."BET FN Price Level")
                {
                    Editable = false;
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ToolTip = 'Specifies the Unit Price.';
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("&Model Card")
            {
                Caption = 'Model Card';
                ToolTip = 'Model Card';
                Image = ViewPage;

                trigger OnAction()
                begin
                    ShowModelForm();
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        NoOnFormat();
    end;

    var
        "No.Attention": Boolean;
        "No.Emphasize": Boolean;

    /// <summary>
    /// ShowModelForm.
    /// </summary>
    procedure ShowModelForm()
    var
        Item_LT: Record Item;
    begin
        Item_LT.Reset();
        Item_LT.SetCurrentKey(Item_LT."BET FN Collection");
        Item_LT.SetRange(Item_LT."BET FN Collection", Rec."BET FN Collection");
        Item_LT := Rec;
        if Item_LT.Find() then
            Page.RunModal(Page::"BET FN Model Card", Item_LT);
    end;

    local procedure NoOnFormat()
    begin
        case Rec."BET FN Model Status" of
            Rec."BET FN Model Status"::Sale:
                begin
                    "No.Emphasize" := false;
                    "No.Attention" := false;
                end;
            Rec."BET FN Model Status"::Preparation:
                begin
                    "No.Emphasize" := true;
                    "No.Attention" := true;
                end;
            Rec."BET FN Model Status"::Production:
                "No.Emphasize" := true;
        end;
    end;
}

