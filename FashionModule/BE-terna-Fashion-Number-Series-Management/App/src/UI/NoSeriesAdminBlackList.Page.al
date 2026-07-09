namespace BeTerna.Fashion.NoSeriesManagement;

page 5594892 "No. Series Admin. Black List"
{
    ApplicationArea = All;
    Caption = 'No. Series Administration Black List';
    PageType = List;
    DeleteAllowed = true;
    SourceTable = "No. Series Admin. Black List";
    UsageCategory = None;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Company Name"; Rec."Company Name")
                {
                }
                field("Table No."; Rec."Table No.")
                {
                }
                field("Table Caption"; Rec."Table Caption")
                {
                }
                field("Table Obsolete State"; Rec."Table Obsolete State")
                {
                    StyleExpr = StyleTableObsoleteState;

                }
                field("Field No."; Rec."Field No.")
                {
                }
                field("Field Caption"; Rec."Field Caption")
                {
                }
                field("Field Obsolete State"; Rec."Field Obsolete State")
                {
                    StyleExpr = StyleFieldObsoleteState;
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            group(Function)
            {
                Caption = 'Functions';
                Image = Action;
                action(InitializeAll)
                {
                    ApplicationArea = All;
                    Caption = 'Initialize all';
                    ToolTip = 'This will initialize the Blacklist. All existing records will be deleted.';
                    Image = Insert;

                    trigger OnAction()
                    begin
                        NoSeriesAdminManagement.NewInitializationNoSeriesAdministrationBlackList(true);
                    end;
                }
            }
        }

        area(Promoted)
        {
            group(ProcessGroup)
            {
                Caption = 'Process';
                actionref(InitializeAll_Promoted; InitializeAll)
                {
                }
            }
        }

    }

    trigger OnAfterGetRecord()
    begin
        SetStyle();
    end;

    local procedure SetStyle()
    begin
        StyleCellDataTable := StyleCellDataTable::None;
        StyleCellDataField := StyleCellDataField::None;

        case Rec."Table Obsolete State" of
            Rec."Table Obsolete State"::Pending:
                StyleCellDataTable := StyleCellDataTable::Ambiguous;
            Rec."Table Obsolete State"::Removed:
                StyleCellDataTable := StyleCellDataTable::Attention;
        end;

        case Rec."Field Obsolete State" of
            Rec."Field Obsolete State"::Pending:
                StyleCellDataField := StyleCellDataField::Ambiguous;
            Rec."Field Obsolete State"::Removed:
                StyleCellDataField := StyleCellDataField::Attention;
        end;
        StyleFieldObsoleteState := Format(StyleCellDataField);
        StyleTableObsoleteState := Format(StyleCellDataTable);
    end;


    var
        NoSeriesAdminManagement: Codeunit "No Series Admin Management";
        StyleCellDataTable: PageStyle;
        StyleCellDataField: PageStyle;
        StyleFieldObsoleteState: Text;
        StyleTableObsoleteState: Text;
}