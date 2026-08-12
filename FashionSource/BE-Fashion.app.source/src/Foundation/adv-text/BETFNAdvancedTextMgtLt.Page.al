/// <summary>
/// [adv-text]
/// Modules: 
/// </summary>
page 5232637 "BET FN Advanced Text Mgt Lt"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Text Management List';
    CardPageId = "BET FN Advanced Text Mgt";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Advanced Text Mgt Hdr";
    SourceTableView = sorting("Source Table", "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4", "Language Code", "All Language Codes", "Starting Date", "Ending Date");
    Extensible = true;
    Permissions = tabledata "AllObjWithCaption" = r;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field(SourceTableCaption; SourceTableCaption_G)
                {
                    ToolTip = 'Specifies the Source Table Name.';
                    Caption = 'Source Table Name';
                }
                field("Source Field 1"; Rec."Source Field 1")
                {
                    CaptionClass = GetCaptionClassValue(1);
                }
                field("Source Field 2"; Rec."Source Field 2")
                {
                    CaptionClass = GetCaptionClassValue(2);
                }
                field("Source Field 3"; Rec."Source Field 3")
                {
                    CaptionClass = GetCaptionClassValue(3);
                }
                field("Source Field 4"; Rec."Source Field 4")
                {
                    CaptionClass = GetCaptionClassValue(4);
                }
                field("Language Code"; Rec."Language Code")
                {
                }
                field("Starting Date"; Rec."Starting Date")
                {
                }
                field("Ending Date"; Rec."Ending Date")
                {
                }
                field("All Language Codes"; Rec."All Language Codes")
                {
                }
                field("Manually Text"; Rec."Manually Text")
                {
                }
                field("Sales Quote"; Rec."Sales Quote")
                {
                }
                field("Sales Invoice"; Rec."Sales Invoice")
                {
                }
                field("Sales Order"; Rec."Sales Order")
                {
                }
                field("Sales Credit Memo"; Rec."Sales Credit Memo")
                {
                }
                field("Sales Blanket Order"; Rec."Sales Blanket Order")
                {
                }
                field("Sales Return Order"; Rec."Sales Return Order")
                {
                }
                field("Prepmt. Sales Invoice"; Rec."Prepmt. Sales Invoice")
                {
                }
                field("Prepmt. Sales Credit Memo"; Rec."Prepmt. Sales Credit Memo")
                {
                }
                field("Purchase Quote"; Rec."Purchase Quote")
                {
                }
                field("Purchase Invoice"; Rec."Purchase Invoice")
                {
                }
                field("Purchase Order"; Rec."Purchase Order")
                {
                }
                field("Purchase Credit Memo"; Rec."Purchase Credit Memo")
                {
                }
                field("Purchase Blanket Order"; Rec."Purchase Blanket Order")
                {
                }
                field("Purchase Return Order"; Rec."Purchase Return Order")
                {
                }
                field("Prepmt. Purchase Invoice"; Rec."Prepmt. Purchase Invoice")
                {
                }
                field("Prepmt. Purchase Credit Memo"; Rec."Prepmt. Purchase Credit Memo")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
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
        AllObjWithCaption: Record AllObjWithCaption;
    begin
        if Rec."Source Table" <> 0 then begin
            AllObjWithCaption.Reset();
            AllObjWithCaption.SetRange("Object Type", AllObjWithCaption."Object Type"::Table);
            AllObjWithCaption.SetRange("Object ID", Rec."Source Table");
            if AllObjWithCaption.FindFirst() then
                SourceTableCaption_G := AllObjWithCaption."Object Caption";
        end;
    end;

    var
        Caption_G: array[4] of Text[250];
        SourceTableCaption_G: Text[250];

    /// <summary>
    /// Show Caption.
    /// </summary>
    procedure ShowCaption()
    var
        i: Integer;
    begin
        Clear(Caption_G);
        for i := 1 to ArrayLen(Caption_G) do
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

    /// <summary>
    /// Get Caption Class Value.
    /// </summary>
    /// <param name="FieldNoParam">Integer.</param>
    /// <returns>Return value of type Text[30].</returns>
    procedure GetCaptionClassValue(FieldNoParam: Integer): Text[30]
    begin
        if Caption_G[FieldNoParam] = '' then
            exit(' ')
        else
            exit(Caption_G[FieldNoParam]);
    end;
}

