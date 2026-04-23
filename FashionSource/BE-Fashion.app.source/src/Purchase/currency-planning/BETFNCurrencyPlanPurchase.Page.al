/// <summary>
/// [currency-planning]
/// Modules: 
/// </summary>
page 5407609 "BET FN Currency Plan Purchase"
{
    Caption = 'Currency Purchase';
    PageType = Card;
    SourceTable = "Bank Account";
    ApplicationArea = All;
    UsageCategory = None;
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(Allgemein)
            {
                Editable = false;
                field(No; Rec."No.")
                {
                }
                field(Name; Rec.Name)
                {
                }
                field(CurrencyCode; Rec."Currency Code")
                {
                }
            }
            part(Control73309; "BET FN Curr Plan Purch Subpage")
            {
                SubPageLink = "Bank Account" = field("No."),
                               Currency = field("Currency Code");
            }
        }
        area(FactBoxes)
        {
            systempart(Control73307; Notes)
            {
            }
            systempart(Control73306; MyNotes)
            {
            }
            systempart(Control73305; Links)
            {
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    var
        FieldIsEmptyErr: Label 'Field %1 in data record %2 %3 cannot be empty.', Comment = '%1 = Fieldname, %2 = Document Caption, %3 = Document No.';
    begin
        if Rec."Currency Code" = '' then
            Error(FieldIsEmptyErr, Rec.FieldCaption("Currency Code"), Rec.TableCaption(), Rec."No.");
    end;
}