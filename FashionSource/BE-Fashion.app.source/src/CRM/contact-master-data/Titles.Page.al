/// <summary>
/// [crm]
/// Setup list for academic and noble titles, including the salutation proposed for each title.
/// </summary>
namespace BeTerna.Fashion.CRM;

page 5079434 "Titles"
{
    AccessByPermission = tabledata "Title" = R;
    ApplicationArea = All;
    Caption = 'Titles';
    PageType = List;
    SourceTable = "Title";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field(Type; Rec.Type)
                {
                }
                field("No. of Salutations Assigned"; GetNoOfSalutationsAssigned())
                {
                    Caption = 'No. of Salutations Assigned';
                    Editable = false;
                    ToolTip = 'Specifies the No. of Salutations Assigned.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079208; Links)
            {
                Visible = true;
            }
            systempart(Control5079207; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(AssignedSalutations)
            {
                Caption = 'Assigned Salutations';
                Image = Line;
                ToolTip = 'Opens the salutations assigned to the title.';

                trigger OnAction()
                var
                    SalutationAssigned: Record "Salutation Assigned";
                begin
                    case Rec.Type of
                        Rec.Type::"Noble Title":
                            SalutationAssigned.SetRange("Noble Title", Rec.Code);
                        Rec.Type::"Academic Title":
                            SalutationAssigned.SetRange("Academic Title", Rec.Code);
                    end;

                    Page.Run(Page::"Salutation Assigned", SalutationAssigned);
                end;
            }
        }
    }
    trigger OnNewRecord(BelowxRec: Boolean)
    var
        TitleType: Enum "Title Type";
    begin
        if Evaluate(TitleType, Rec.GetFilter("Type")) then
            Rec.Validate(Type, TitleType);
    end;

    local procedure GetNoOfSalutationsAssigned(): Integer
    var
        SalutationAssigned: Record "Salutation Assigned";
    begin
        case Rec.Type of
            Rec.Type::"Noble Title":
                SalutationAssigned.SetRange("Noble Title", Rec.Code);
            Rec.Type::"Academic Title":
                SalutationAssigned.SetRange("Academic Title", Rec.Code);
            else
                exit(0);
        end;

        exit(SalutationAssigned.Count());
    end;
}
