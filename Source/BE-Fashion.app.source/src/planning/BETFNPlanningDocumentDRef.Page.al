/// <summary>
/// [planning]
/// Modules: 
/// </summary>
page 5138642 "BET FN Planning Document D Ref"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Planning Doc. Date Ref.';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "BET FN Planning Document D Ref";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Planning Document No."; "Planning Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Planning Document No.';
                    Editable = false;
                }
                field(Date; Date)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Date.';
                    Editable = false;
                }
                field("Reference Date"; "Reference Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reference Date.';
                    Editable = false;
                }
                field(Weight; Weight)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Weight.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(Percentage; Percentage)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Percentage.';
                    Editable = false;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    var
        PlanDoc_LT: Record "BET FN Planning Document";
        FilterText_L: Text[250];
        PlanDocNotFoundErr: Label 'Planning Document not found.';
    begin
        if not PlanDoc_LT.Get("Planning Document No.") then
            Error(PlanDocNotFoundErr);

        // ### Filter dürfen nicht aufgehoben werden:
        FilterText_L := GetView();
        FilterGroup := 2;
        SetView(FilterText_L);
        FilterGroup := 0;
    end;
}

