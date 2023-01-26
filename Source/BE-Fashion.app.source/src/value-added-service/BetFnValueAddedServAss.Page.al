/// <summary>
/// [value-added-services]
/// Modules: 
/// </summary>
page 5594071 "BET FN Value Added Serv. Ass."
{
    // version FN,VAS

    // beterna FD 02.11.2021  - #16223 Value Added Services

    Caption = 'Value Added Services Assigned';
    PageType = List;
    SourceTable = "BET FN Value Added Serv. Ass.";
    SourceTableView = sorting(Sequence);

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(ValueAddedServiceCode; Rec."Value Added Service Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Value Added Service Code.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(VASDescription; Rec."VAS Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the VAS Description.';
                }
                field(VASAppliesTo; Rec."VAS Applies-To")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the VAS Applies-to.';
                }
                field(Sequence; Rec.Sequence)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Sequence.';
                }
                field(Disabled; Rec.Disabled)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Disabled.';
                }
                field("Source Table"; Rec."Source Table")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Source Table.';
                }
                field("Source SystemId"; Rec."Source SystemId")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Source SystemId.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Control5079200; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(ValueAddedServicesFromGroup)
            {
                Caption = 'Get Services From Group';
                Image = ServiceCode;
                ApplicationArea = All;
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
        Rec.SetRange("Source Table", RecRef_PRR.Number);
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
        RecRef_LRR: RecordRef;
        AddValueAddedServicesFromGroup_Qst: Label 'Do you really want to add value added services from a group?\ Next please choose the group to add.';
    begin
        if not Confirm(AddValueAddedServicesFromGroup_Qst, false) then
            exit;

        RecRef_LRR.GetTable(Rec);
        ValueAddedServiceGroup_LT.Reset();
        if Page.RunModal(0, ValueAddedServiceGroup_LT) = Action::LookupOK then
            ValueAddedServicesMgt_LC.AttachValueAddedServicesFromGroup(ValueAddedServiceGroup_LT, RecRef_LRR);
    end;
}

