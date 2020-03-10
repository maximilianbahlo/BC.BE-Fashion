page 5138655 "Scenario Dimension"
{
    Caption = 'Scenario Dimension';
    PageType = ListPart;
    SourceTable = "Scenario Dimension";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Scenario Code"; "Scenario Code")
                {
                    Visible = false;
                }
                field("Code"; Code)
                {
                    Editable = CodeEditable;
                }
                field(Description; Description)
                {
                    Editable = false;
                }
                field("Table No."; "Table No.")
                {
                    Editable = false;
                }
                field(Lines; Lines)
                {
                    DrillDown = false;
                    Editable = false;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        DoOnAfterGetCurrRecord();
    end;

    trigger OnInit()
    begin
        CodeEditable := true;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        DoOnAfterGetCurrRecord();
    end;

    local procedure DoOnAfterGetCurrRecord()
    begin
        xRec := Rec;
        CodeEditable := not Dateline;
    end;

    var
        [InDataSet]
        CodeEditable: Boolean;

    procedure UpdateSubform1()
    begin
        CurrPage.Update(false);
    end;
}

