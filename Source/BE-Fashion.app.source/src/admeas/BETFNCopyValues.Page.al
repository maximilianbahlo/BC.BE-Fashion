/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
//#pragma implicitwith disable
page 5138704 "BET FN Copy Values"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Coyp Values';
    PageType = Card;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("From Column"; FromColumn)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the From Column.';
                    Caption = 'Copy from Column:';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        AdmeasColumnTemplateLine_LT: Record "BET FN Admeas Col Tmplt Ln";
                    begin
                        AdmeasColumnTemplateLine_LT.Reset();
                        AdmeasColumnTemplateLine_LT.FilterGroup(2);
                        AdmeasColumnTemplateLine_LT.SetRange("Admeas. Template Column Header", TemplateColumnHeader_G);
                        AdmeasColumnTemplateLine_LT.FilterGroup(0);
                        if Page.RunModal(0, AdmeasColumnTemplateLine_LT) = Action::LookupOK then
                            FromColumn := AdmeasColumnTemplateLine_LT.Caption
                        else
                            FromColumn := '';
                    end;
                }
                field("To Column"; ToColumn)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the To Column.';
                    Caption = 'Copy to Column:';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        AdmeasColumnTemplateLine_LT: Record "BET FN Admeas Col Tmplt Ln";
                    begin
                        AdmeasColumnTemplateLine_LT.Reset();
                        AdmeasColumnTemplateLine_LT.FilterGroup(2);
                        AdmeasColumnTemplateLine_LT.SetRange("Admeas. Template Column Header", TemplateColumnHeader_G);
                        AdmeasColumnTemplateLine_LT.FilterGroup(0);
                        if Page.RunModal(0, AdmeasColumnTemplateLine_LT) = Action::LookupOK then
                            ToColumn := AdmeasColumnTemplateLine_LT.Caption
                        else
                            ToColumn := '';
                    end;
                }
            }
        }
    }

    actions
    {
    }

    var
        FromColumn: Code[20];
        ToColumn: Code[20];
        TemplateColumnHeader_G: Code[20];

    [Scope('OnPrem')]
    procedure TransferTemplateColumnHeader(TemplateColumnHeader_P: Code[20])
    begin
        TemplateColumnHeader_G := TemplateColumnHeader_P;
    end;

    [Scope('OnPrem')]
    procedure GetTemplateColumnLines(var FromColumn_P: Code[20]; var ToColumn_P: Code[20])
    begin
        FromColumn_P := FromColumn;
        ToColumn_P := ToColumn;
    end;
}

//#pragma implicitwith restore

