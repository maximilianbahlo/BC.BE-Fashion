/// <summary>
/// [value-added-services]
/// Modules: 
/// </summary>
page 5594071 "BET FN Value Added Serv. Ass."
{
    // version FN,VAS

    Caption = 'Value Added Services Assigned';
    PageType = List;
    SourceTable = "BET FN Value Added Serv. Ass.";
    SourceTableView = sorting(Sequence);
    ApplicationArea = All;
    UsageCategory = None;
    Extensible = true;
    Permissions = tabledata "BET FN Value Added Serv. Group" = r;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(ValueAddedServiceCode; Rec."Value Added Service Code")
                {
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(VASDescription; Rec."VAS Description")
                {
                }
                field(VASAppliesTo; Rec."VAS Applies-To")
                {
                    Editable = false;
                }
                field(Sequence; Rec.Sequence)
                {
                }
                field(Disabled; Rec.Disabled)
                {
                }
                field("Source Table"; Rec."Source Table")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Source SystemId"; Rec."Source SystemId")
                {
                    Editable = false;
                    Visible = false;
                }
                field("VAS Group Code"; Rec."VAS Group Code")
                {
                    Editable = false;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079201; Notes)
            {
            }
            systempart(Control5079200; Links)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ValueAddedServicesFromGroup)
            {
                Caption = 'Get Services From Group';
                Image = ServiceCode;
                ToolTip = 'Get Services From Group.';

                trigger OnAction()
                begin
                    CallGetValueAddedServicesFromGroup();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_New)
            {
                Caption = 'New';

                actionref(ValueAddedServicesFromGroup_Promoted; ValueAddedServicesFromGroup)
                {
                }
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    var
        RecRef_LRR: RecordRef;
    begin
        RecRef_LRR.GetTable(Rec);
        Rec.SetSource(RecRef_LRR, IsMasterData_G);
    end;

    var
        IsMasterData_G: Boolean;

    procedure EditValueAddedServices(RecRef_PRR: RecordRef)
    begin
        Rec.SetRange("Source Table", RecRef_PRR.Number());
        Rec.SetRange("Source SystemId", RecRef_PRR.Field(RecRef_PRR.SystemIdNo()).Value());
        Rec.SetSource(RecRef_PRR, IsMasterData_G);
    end;

    procedure SetParameters(DocumentColumnsVisible_P: Boolean; IsMasterData_P: Boolean)
    begin
        IsMasterData_G := IsMasterData_P;
    end;

    local procedure CallGetValueAddedServicesFromGroup()
    var
        ValueAddedServiceGroup_LT: Record "BET FN Value Added Serv. Group";
        ValueAddedServicesMgt_LC: Codeunit "BET FN Value Added Serv. Mgt.";
        ConfirmManagement: Codeunit "Confirm Management";
        RecRef_LRR: RecordRef;
        AddValueAddedServicesFromGroup_Qst: Label 'Do you really want to add value added services from a group?\ Next please choose the group to add.';
    begin
        if not ConfirmManagement.GetResponse(AddValueAddedServicesFromGroup_Qst, false) then
            exit;

        RecRef_LRR.GetTable(Rec);
        ValueAddedServiceGroup_LT.Reset();
        if Page.RunModal(0, ValueAddedServiceGroup_LT) = Action::LookupOK then
            ValueAddedServicesMgt_LC.AttachValueAddedServicesFromGroup(ValueAddedServiceGroup_LT, RecRef_LRR);
    end;
}

