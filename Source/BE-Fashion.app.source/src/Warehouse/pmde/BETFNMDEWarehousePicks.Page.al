/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407690 "BET FN MDE Warehouse Picks"
{
    Caption = 'Warehouse Picks';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Warehouse Activity Header";
    SourceTableTemporary = true;
    SourceTableView = where(Type = const(Pick));
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    StyleExpr = StyleMeAssigned_G;
                    ToolTip = 'Specifies the current Whse. Activitiy.';
                }
                field("Total Quantity Outstand. Take"; Rec."BET FN Total Qty Outstd Take")
                {
                    StyleExpr = StyleMeAssigned_G;
                    ToolTip = 'Specifies the quanity to take.';
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                    StyleExpr = StyleMeAssigned_G;
                    ToolTip = 'Specifies the earliest Shipment Date.';
                }
                field("Created Date"; Rec."BET FN Created Date")
                {
                    StyleExpr = StyleMeAssigned_G;
                    ToolTip = 'Specifies the create Date of the Whse. Activitiy.';
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#15009 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '22.4';
                }
                field("System Created At"; Rec.SystemCreatedAt)
                {
                    StyleExpr = StyleMeAssigned_G;
                    ToolTip = 'Specifies the create Date of the Whse. Activitiy.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Sign)
            {
                Caption = 'Sign';
                Gesture = LeftSwipe;
                Image = Completed;
                Scope = Repeater;
                ToolTip = 'When selected, the picking document is assigned..';
                Visible = Assign_G;

                trigger OnAction()
                var
                    MDEPickWhseMgt_GC: Codeunit "BET FN MDE Pick Whse Mgt";
                begin
                    MDEPickWhseMgt_GC.AssignWarehousePick(Rec, CopyStr(UserId, 1, 50));
                end;
            }
            action(Unsign)
            {
                Caption = 'Unsign';
                Gesture = RightSwipe;
                Image = ChangeStatus;
                Scope = Repeater;
                ToolTip = 'When unselected the picking document is unassigned..';
                Visible = not Assign_G;

                trigger OnAction()
                begin
                    MDEPickWhseMgt_GC.UnsignWarehousePick(Rec, CopyStr(UserId, 1, 50));
                end;
            }
            action(Process)
            {
                Caption = 'Process';
                Gesture = LeftSwipe;
                Image = OpenJournal;
                Scope = Repeater;
                ToolTip = 'When Process, the current document is ready to pick.';
                Visible = not Assign_G;

                trigger OnAction()
                begin
                    MDEPickWhseMgt_GC.OpenMDEWarehousePick(Rec."Location Code", CopyStr(UserId(), 1, 50), Rec."No.");
                    CurrPage.Close();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_New)
            {
                Caption = 'New';

                actionref(Sign_Promoted; Sign)
                {
                }
                actionref(Unsign_Promoted; Unsign)
                {
                }
                actionref(Process_Promoted; Process)
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetStyle();
    end;

    var
        MDEPickWhseMgt_GC: Codeunit "BET FN MDE Pick Whse Mgt";
        Assign_G: Boolean;
        StyleMeAssigned_G: Text;


    /// <summary>
    /// SetParameters.
    /// </summary>
    /// <param name="Assign_P">Boolean.</param>
    procedure SetParameters(Assign_P: Boolean)
    begin
        Assign_G := Assign_P;
    end;


    /// <summary>
    /// SetRecords.
    /// </summary>
    /// <param name="WarehouseActivityHeader_PTT">Temporary VAR Record "Warehouse Activity Header".</param>
    procedure SetRecords(var WarehouseActivityHeader_PTT: Record "Warehouse Activity Header" temporary)
    begin
        Rec.Copy(WarehouseActivityHeader_PTT, true);
    end;

    local procedure SetStyle()
    begin
        StyleMeAssigned_G := '';
        if Rec."Assigned User ID" <> '' then
            StyleMeAssigned_G := 'Strong'
    end;
}

