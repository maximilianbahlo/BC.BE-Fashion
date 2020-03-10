page 5232637 "Advanced Text Mgt. List"
{
    // BEDAV TJ 20.06.13 Weiterentwicklung Textbausteine NAV-Standard

    Caption = 'Text Management List';
    CardPageID = "Advanced Text Mgt.";
    Editable = false;
    PageType = List;
    SourceTable = "Advanced Text Mgt. Header";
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
                    Caption = 'Source Table Name';
                }
                field("Source Field 1"; "Source Field 1")
                {
                    CaptionClass = GetCaptionClassValue(1);
                }
                field("Source Field 2"; "Source Field 2")
                {
                    CaptionClass = GetCaptionClassValue(2);
                }
                field("Source Field 3"; "Source Field 3")
                {
                    CaptionClass = GetCaptionClassValue(3);
                }
                field("Source Field 4"; "Source Field 4")
                {
                    CaptionClass = GetCaptionClassValue(4);
                }
                field("Language Code"; "Language Code")
                {
                }
                field("Starting Date"; "Starting Date")
                {
                }
                field("Ending Date"; "Ending Date")
                {
                }
                field("All Language Codes"; "All Language Codes")
                {
                }
                field("Manually Text"; "Manually Text")
                {
                }
                field("Sales Quote"; "Sales Quote")
                {
                }
                field("Sales Invoice"; "Sales Invoice")
                {
                }
                field("Sales Order"; "Sales Order")
                {
                }
                field("Sales Credit Memo"; "Sales Credit Memo")
                {
                }
                field("Sales Blanket Order"; "Sales Blanket Order")
                {
                }
                field("Sales Return Order"; "Sales Return Order")
                {
                }
                field("Prepmt. Sales Invoice"; "Prepmt. Sales Invoice")
                {
                }
                field("Prepmt. Sales Credit Memo"; "Prepmt. Sales Credit Memo")
                {
                }
                field("Purchase Quote"; "Purchase Quote")
                {
                }
                field("Purchase Invoice"; "Purchase Invoice")
                {
                }
                field("Purchase Order"; "Purchase Order")
                {
                }
                field("Purchase Credit Memo"; "Purchase Credit Memo")
                {
                }
                field("Purchase Blanket Order"; "Purchase Blanket Order")
                {
                }
                field("Purchase Return Order"; "Purchase Return Order")
                {
                }
                field("Prepmt. Purchase Invoice"; "Prepmt. Purchase Invoice")
                {
                }
                field("Prepmt. Purchase Credit Memo"; "Prepmt. Purchase Credit Memo")
                {
                }
            }
        }
        area(factboxes)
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
        Object_LT: Record "Object";
    begin
        if "Source Table" <> 0 then begin
            Object_LT.Reset();
            Object_LT.SetRange(Type, Object_LT.Type::Table);
            Object_LT.SetRange(ID, "Source Table");
            if Object_LT.FindFirst() then begin
                Object_LT.CalcFields(Caption);
                SourceTableCaption_G := Object_LT.Caption;
            end;
        end;
    end;

    var
        SourceTableCaption_G: Text[250];
        Caption_G: array[4] of Text[250];

    [Scope('OnPrem')]
    procedure ShowCaption()
    var
        i: Integer;
    begin
        Clear(Caption_G);
        for i := 1 to ArrayLen(Caption_G) do
            case i of
                1:
                    Caption_G[i] := "Source Field 1 Caption";
                2:
                    Caption_G[i] := "Source Field 2 Caption";
                3:
                    Caption_G[i] := "Source Field 3 Caption";
                4:
                    Caption_G[i] := "Source Field 4 Caption";
                else
                    Caption_G[i] := '';
            end;
    end;

    [Scope('OnPrem')]
    procedure GetCaptionClassValue(FieldNo_P: Integer): Text[30]
    begin
        if Caption_G[FieldNo_P] = '' then
            exit(' ')
        else
            exit(Caption_G[FieldNo_P]);
    end;
}

