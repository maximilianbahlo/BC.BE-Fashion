/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
page 5232724 "BET FN Pickg Prpsl Item Presel"
{
    ApplicationArea = All;
    UsageCategory = None;
    AutoSplitKey = true;
    Caption = 'Picking Proposal Item Presel.';
    PageType = List;
    SourceTable = "BET FN Pickg Prpsl Item Presel";
    Extensible = true;
    Permissions = tabledata "AllObjWithCaption" = r;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Item No."; Rec."Item No.")
                {
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Description 2"; Rec."Description 2")
                {
                    Visible = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Visible = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                }
                field(Size; Rec.Size)
                {
                }
                field("Colour Code"; Rec."Colour Code")
                {
                }
                field("Colour Description"; Rec."Colour Description")
                {
                }
                field("Location Code"; Rec."Location Code")
                {
                }
                field("Source Type Desc."; SourceTypeDescr_G)
                {
                    ToolTip = 'Specifies the Source Type Desc.';
                    Caption = 'Source Type Description';
                    Editable = false;
                }
                field("Source Type"; Rec."Source Type")
                {
                    Visible = false;
                }
                field("Source Subtype"; Rec."Source Subtype")
                {
                    Visible = false;
                }
                field("Source No."; Rec."Source No.")
                {
                }
                field("Source Line No."; Rec."Source Line No.")
                {
                }
                field("Created from User"; FNHelperFuncs.GetUserNameFromSecurityId(Rec."SystemCreatedBy"))
                {
                    Caption = 'Created by User';
                    ToolTip = 'Specifies the user that has created the record.';
                }
                field("Created Date"; Rec."SystemCreatedAt")
                {
                    ToolTip = 'Specifies the Creation Date.';
                }
                field("Created Time"; Rec."Created Time")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#47983 Pending removal - Use SystemCreatedBy/SystemCreatedAt (will be removed in version 30.4)';
                    ObsoleteTag = '27.4';
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Get Posted Whse. Receipt")
            {
                Caption = 'Get posted Whse. Receipt';
                ToolTip = 'Get posted Whse. Receipt';
                Image = PostedReturnReceipt;

                trigger OnAction()
                var
                    PickingProposalMgt_LC: Codeunit "BET FN Picking Proposal Mgt";
                begin
                    Clear(PickingProposalMgt_LC);
                    PickingProposalMgt_LC.PickPropItemPresGetPostedWhsRec(Rec);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Get Posted Whse. Receipt_Promoted"; "Get Posted Whse. Receipt")
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        Object_LT: Record AllObjWithCaption;
    begin
        if Object_LT.Get(Object_LT."Object Type"::Table, Rec."Source Type") then
            SourceTypeDescr_G := Object_LT."Object Caption";
    end;

    var
        FNHelperFuncs: Codeunit "BET FN Helpers General";
        SourceTypeDescr_G: Text;
}

