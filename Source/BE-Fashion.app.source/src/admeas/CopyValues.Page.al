//#pragma implicitwith disable
page 5138704 "Copy Values"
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
                        TemplateColumnLine_LT: Record "Admeas. Column Template Line";
                    begin
                        TemplateColumnLine_LT.Reset();
                        TemplateColumnLine_LT.FilterGroup(2);
                        TemplateColumnLine_LT.SetRange("Admeas. Template Column Header", TemplateColumnHeader_G);
                        TemplateColumnLine_LT.FilterGroup(0);
                        if Page.RunModal(0, TemplateColumnLine_LT) = Action::LookupOK then
                            FromColumn := TemplateColumnLine_LT.Caption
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
                        TemplateColumnLine_LT: Record "Admeas. Column Template Line";
                    begin
                        TemplateColumnLine_LT.Reset();
                        TemplateColumnLine_LT.FilterGroup(2);
                        TemplateColumnLine_LT.SetRange("Admeas. Template Column Header", TemplateColumnHeader_G);
                        TemplateColumnLine_LT.FilterGroup(0);
                        if Page.RunModal(0, TemplateColumnLine_LT) = Action::LookupOK then
                            ToColumn := TemplateColumnLine_LT.Caption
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

