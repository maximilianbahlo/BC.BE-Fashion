/// <summary>
/// [scenario]
/// Modules: 
/// </summary>
page 5138655 "BET FN Scenario Dimension"
{
    Caption = 'Scenario Dimension';
    PageType = ListPart;
    SourceTable = "BET FN Scenario Dimension";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Scenario Code"; "Scenario Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Scenario Code.';
                    Visible = false;
                }
                field("Code"; Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                    Editable = CodeEditable;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Editable = false;
                }
                field("Table No."; "Table No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Table No.';
                    Editable = false;
                }
                field(Lines; Lines)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Lines.';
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

