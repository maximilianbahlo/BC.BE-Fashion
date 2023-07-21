page 5079415 "BET FN Filter Loc AssistEdit"
{
    Caption = 'Specify Filter Value';
    PageType = StandardDialog;
    SourceTable = "BET FN Location Attribute";

    layout
    {
        area(content)
        {
            group(Control14)
            {
                ShowCaption = false;
                group(Control2)
                {
                    ShowCaption = false;
                    Visible = TextGroupVisible;
                    field(TextConditions; TextConditions)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Condition';
                        OptionCaption = 'Contains,Starts With,Ends With,Exact Match';
                        ToolTip = 'Specifies the condition for the filter value. Example: To specify that the value for a Material Description attribute must start with blue, fill the fields as follows: Condition field = Starts With. Value field = blue.';
                    }
                    field(TextValue; TextValueGlobal)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Value';
                        ToolTip = 'Specifies the filter value that the condition applies to.';
                    }
                }
                group(Control9)
                {
                    ShowCaption = false;
                    Visible = NumericGroupVisible;
                    field(NumericConditions; NumericConditions)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Condition';
                        OptionCaption = '=  - Equals,..  - Range,<  - Less,<= - Less or Equal,>  - Greater,>= - Greater or Equal';
                        ToolTip = 'Specifies the condition for the filter value. Example: To specify that the value for a Quantity attribute must be higher than 10, fill the fields as follows: Condition field > Greater. Value field = 10.';

                        trigger OnValidate()
                        begin
                            UpdateGroupVisiblity();
                        end;
                    }
                    field(NumericValue; NumericValue)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Value';
                        ToolTip = 'Specifies the filter value that the condition applies to.';

                        trigger OnValidate()
                        begin
                            ValidateValueIsNumeric(NumericValue);
                        end;
                    }
                    group(Control12)
                    {
                        ShowCaption = false;
                        Visible = NumericGroupMaxValueVisible;
                        field(MaxNumericValue; MaxNumericValue)
                        {
                            ApplicationArea = Basic, Suite;
                            Caption = 'To Value';
                            ToolTip = 'Specifies the end value in the range.';

                            trigger OnValidate()
                            begin
                                ValidateValueIsNumeric(MaxNumericValue);
                            end;
                        }
                    }
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetCurrRecord()
    begin
        UpdateGroupVisiblity();
    end;

    var
        TextValueGlobal: Text[240];
        TextConditions: Option Contains,"Starts With","Ends With","Exact Match";
        NumericConditions: Option "=  - Equals","..  - Range","<  - Less","<= - Less or Equal",">  - Greater",">= - Greater or Equal";
        NumericValue: Text;
        MaxNumericValue: Text;
        NumericGroupVisible: Boolean;
        NumericGroupMaxValueVisible: Boolean;
        TextGroupVisible: Boolean;

    local procedure UpdateGroupVisiblity()
    begin
        TextGroupVisible := Rec.Type = Rec.Type::Text;
        NumericGroupVisible := Rec.Type in [Rec.Type::Decimal, Rec.Type::Integer];
        NumericGroupMaxValueVisible := NumericGroupVisible and (NumericConditions = NumericConditions::"..  - Range")
    end;

    local procedure ValidateValueIsNumeric(TextValue_P: Text)
    var
        ValidDecimal: Decimal;
        ValidInteger: Integer;
    begin
        if Rec.Type = Rec.Type::Decimal then
            Evaluate(ValidDecimal, TextValue_P);

        if Rec.Type = Rec.Type::Integer then
            Evaluate(ValidInteger, TextValue_P);
    end;

    procedure LookupOptionValue(PreviousValue: Text): Text
    var
        LocationAttributeValue: Record "BET FN Loc Attr Value";
        SelectedLocationAttributeValue: Record "BET FN Loc Attr Value";
        SelectLocationAttributeValue: Page "BET FN Loc Attr Select Values";
        OptionFilter: Text;
    begin
        LocationAttributeValue.SetRange("Attribute ID", Rec.ID);
        SelectLocationAttributeValue.SetTableView(LocationAttributeValue);
        // SelectLocationAttributeValue.LOOKUPMODE(true);
        SelectLocationAttributeValue.Editable(false);

        if not (SelectLocationAttributeValue.RunModal() in [Action::OK, Action::LookupOK]) then
            exit(PreviousValue);

        OptionFilter := '';
        SelectLocationAttributeValue.GetSelectedValue(SelectedLocationAttributeValue);
        if SelectedLocationAttributeValue.FindSet() then begin
            repeat
                if SelectedLocationAttributeValue.Value <> '' then
                    OptionFilter := StrSubstNo('%1|%2', SelectedLocationAttributeValue.Value, OptionFilter);
            until SelectedLocationAttributeValue.Next() = 0;
            OptionFilter := CopyStr(OptionFilter, 1, StrLen(OptionFilter) - 1);
        end;

        exit(OptionFilter);
    end;

    procedure GenerateFilter() FilterText: Text
    begin
        case Rec.Type of
            Rec.Type::Decimal, Rec.Type::Integer:
                begin
                    if NumericValue = '' then
                        exit('');

                    if NumericConditions = NumericConditions::"..  - Range" then
                        FilterText := StrSubstNo('%1..%2', NumericValue, MaxNumericValue)
                    else
                        FilterText := StrSubstNo('%1%2', DelChr(CopyStr(Format(NumericConditions), 1, 2), '=', ' '), NumericValue);
                end;
            Rec.Type::Text:
                begin
                    if TextValueGlobal = '' then
                        exit('');

                    case TextConditions of
                        TextConditions::"Starts With":
                            FilterText := StrSubstNo('@%1*', TextValueGlobal);
                        TextConditions::"Ends With":
                            FilterText := StrSubstNo('@*%1', TextValueGlobal);
                        TextConditions::Contains:
                            FilterText := StrSubstNo('@*%1*', TextValueGlobal);
                        TextConditions::"Exact Match":
                            FilterText := StrSubstNo('''%1''', TextValueGlobal);
                    end;
                end;
        end;
    end;
}

