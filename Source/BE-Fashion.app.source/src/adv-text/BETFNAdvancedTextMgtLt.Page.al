/// <summary>
/// [adv-text]
/// Modules: 
/// </summary>
page 5232637 "BET FN Advanced Text Mgt Lt"
{
    // BEDAV TJ 20.06.13 Weiterentwicklung Textbausteine NAV-Standard
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Text Management List';
    CardPageID = "BET FN Advanced Text Mgt";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Advanced Text Mgt Hdr";
    SourceTableView = SORTING("Source Table", "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4", "Language Code", "All Language Codes", "Starting Date", "Ending Date");

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field(SourceTableCaption; SourceTableCaption_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Table Name.';
                    Caption = 'Source Table Name';
                }
                field("Source Field 1"; Rec."Source Field 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Field 1.';
                    CaptionClass = GetCaptionClassValue(1);
                }
                field("Source Field 2"; Rec."Source Field 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Field 2.';
                    CaptionClass = GetCaptionClassValue(2);
                }
                field("Source Field 3"; Rec."Source Field 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Field 3.';
                    CaptionClass = GetCaptionClassValue(3);
                }
                field("Source Field 4"; Rec."Source Field 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Field 4.';
                    CaptionClass = GetCaptionClassValue(4);
                }
                field("Language Code"; Rec."Language Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Language Code.';
                }
                field("Starting Date"; Rec."Starting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Starting Date.';
                }
                field("Ending Date"; Rec."Ending Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ending Date.';
                }
                field("All Language Codes"; Rec."All Language Codes")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the All Language Codes.';
                }
                field("Manually Text"; Rec."Manually Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Manually Text.';
                }
                field("Sales Quote"; Rec."Sales Quote")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Quote.';
                }
                field("Sales Invoice"; Rec."Sales Invoice")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Invoice.';
                }
                field("Sales Order"; Rec."Sales Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Order.';
                }
                field("Sales Credit Memo"; Rec."Sales Credit Memo")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Credit Memo.';
                }
                field("Sales Blanket Order"; Rec."Sales Blanket Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Blanket Order.';
                }
                field("Sales Return Order"; Rec."Sales Return Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Return Order.';
                }
                field("Prepmt. Sales Invoice"; Rec."Prepmt. Sales Invoice")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Prepmt. Sales Invoice.';
                }
                field("Prepmt. Sales Credit Memo"; Rec."Prepmt. Sales Credit Memo")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Prepmt. Sales Credit Memo.';
                }
                field("Purchase Quote"; Rec."Purchase Quote")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Quote.';
                }
                field("Purchase Invoice"; Rec."Purchase Invoice")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Invoice.';
                }
                field("Purchase Order"; Rec."Purchase Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Order.';
                }
                field("Purchase Credit Memo"; Rec."Purchase Credit Memo")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Credit Memo.';
                }
                field("Purchase Blanket Order"; Rec."Purchase Blanket Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Blanket Order.';
                }
                field("Purchase Return Order"; Rec."Purchase Return Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Return Order.';
                }
                field("Prepmt. Purchase Invoice"; Rec."Prepmt. Purchase Invoice")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Prepmt. Purchase Invoice.';
                }
                field("Prepmt. Purchase Credit Memo"; Rec."Prepmt. Purchase Credit Memo")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Prepmt. Purchase Credit Memo.';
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
    }

    trigger OnAfterGetCurrRecord()
    begin
        ShowCaption();
    end;

    trigger OnAfterGetRecord()
    var
        Object_LT: Record "AllObjWithCaption";
    begin
        if Rec."Source Table" <> 0 then begin
            Object_LT.Reset();
            Object_LT.SetRange("Object Type", Object_LT."Object Type"::Table);
            Object_LT.SetRange("Object ID", Rec."Source Table");
            if Object_LT.FindFirst() then begin
                Object_LT.CalcFields("Object Caption");
                SourceTableCaption_G := Object_LT."Object Caption";
            end;
        end;
    end;

    var
        SourceTableCaption_G: Text[250];
        Caption_G: array[4] of Text[250];

    procedure ShowCaption()
    var
        i: Integer;
    begin
        Clear(Caption_G);
        for i := 1 to ArrayLen(Caption_G) do begin
            case i of
                1:
                    Caption_G[i] := Rec."Source Field 1 Caption";
                2:
                    Caption_G[i] := Rec."Source Field 2 Caption";
                3:
                    Caption_G[i] := Rec."Source Field 3 Caption";
                4:
                    Caption_G[i] := Rec."Source Field 4 Caption";
                else
                    Caption_G[i] := '';
            end;
        end;
    end;

    procedure GetCaptionClassValue(FieldNo_P: Integer): Text[30]
    begin
        if Caption_G[FieldNo_P] = '' then
            exit(' ')
        else
            exit(Caption_G[FieldNo_P]);
    end;
}

