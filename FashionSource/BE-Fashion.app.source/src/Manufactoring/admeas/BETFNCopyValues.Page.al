/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
page 5138704 "BET FN Copy Values"
{
    Caption = 'Copy Values';
    PageType = Card;
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN Admeas Col Tmplt Ln" = r;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("From Column"; FromColumnGlobal)
                {
                    ToolTip = 'Specifies the From Column.';
                    Caption = 'From Column';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        BETFNAdmeasurementTmpltLn: Record "BET FN Admeas Col Tmplt Ln";
                    begin
                        BETFNAdmeasurementTmpltLn.Reset();
                        BETFNAdmeasurementTmpltLn.FilterGroup(2);
                        BETFNAdmeasurementTmpltLn.SetRange("Admeas. Template Column Header", TemplateColumnHeaderGlobal);
                        BETFNAdmeasurementTmpltLn.FilterGroup(0);
                        if Page.RunModal(0, BETFNAdmeasurementTmpltLn) = Action::LookupOK then
                            FromColumnGlobal := BETFNAdmeasurementTmpltLn.Caption
                        else
                            FromColumnGlobal := '';
                    end;
                }
                field("To Column"; ToColumnGlobal)
                {
                    ToolTip = 'Specifies the To Column.';
                    Caption = 'To Column';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        BETFNAdmeasurementTmpltLn: Record "BET FN Admeas Col Tmplt Ln";
                    begin
                        BETFNAdmeasurementTmpltLn.Reset();
                        BETFNAdmeasurementTmpltLn.FilterGroup(2);
                        BETFNAdmeasurementTmpltLn.SetRange("Admeas. Template Column Header", TemplateColumnHeaderGlobal);
                        BETFNAdmeasurementTmpltLn.FilterGroup(0);
                        if Page.RunModal(0, BETFNAdmeasurementTmpltLn) = Action::LookupOK then
                            ToColumnGlobal := BETFNAdmeasurementTmpltLn.Caption
                        else
                            ToColumnGlobal := '';
                    end;
                }
            }
        }
    }

    actions
    {
    }

    var
        FromColumnGlobal: Code[20];
        TemplateColumnHeaderGlobal: Code[20];
        ToColumnGlobal: Code[20];

    /// <summary>
    /// Transfer Template Column Header.
    /// </summary>
    /// <param name="TemplateColumnHeader">Code[20].</param>
    procedure TransferTemplateColumnHeader(TemplateColumnHeader: Code[20])
    begin
        TemplateColumnHeaderGlobal := TemplateColumnHeader;
    end;

    /// <summary>
    /// Get Template Column Lines.
    /// </summary>
    /// <param name="FromColumn">VAR Code[20].</param>
    /// <param name="ToColumn">VAR Code[20].</param>
    procedure GetTemplateColumnLines(var FromColumn: Code[20]; var ToColumn: Code[20])
    begin
        FromColumn := FromColumnGlobal;
        ToColumn := ToColumnGlobal;
    end;
}
