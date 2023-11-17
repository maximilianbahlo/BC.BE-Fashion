/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
page 5232724 "BET FN Pickg Prpsl Item Presel"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    AutoSplitKey = true;
    Caption = 'Picking Proposal Item Presel.';
    PageType = List;
    SourceTable = "BET FN Pickg Prpsl Item Presel";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ToolTip = 'Specifies the Item No. 2.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Description 2"; Rec."Description 2")
                {
                    ToolTip = 'Specifies the Description 2.';
                    Visible = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the Variant Code.';
                    Visible = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ToolTip = 'Specifies the Colour Code.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ToolTip = 'Specifies the Colour Description.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                }
                field("Source Type Desc."; SourceTypeDescr_G)
                {
                    ToolTip = 'Specifies the Source Type Desc.';
                    Caption = 'Source Type Description';
                    Editable = false;
                }
                field("Source Type"; Rec."Source Type")
                {
                    ToolTip = 'Specifies the Source Type.';
                    Visible = false;
                }
                field("Source Subtype"; Rec."Source Subtype")
                {
                    ToolTip = 'Specifies the Source Subtype.';
                    Visible = false;
                }
                field("Source No."; Rec."Source No.")
                {
                    ToolTip = 'Specifies the Source No.';
                }
                field("Source Line No."; Rec."Source Line No.")
                {
                    ToolTip = 'Specifies the Source Line No.';
                }
                field("Created from User"; Rec."Created from User")
                {
                    ToolTip = 'Specifies the creating user.';
                }
                field("Created Date"; Rec."Created Date")
                {
                    ToolTip = 'Specifies the creation date.';
                }
                field("Created Time"; Rec."Created Time")
                {
                    ToolTip = 'Specifies the Creation Time.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Geb. Wareneingang holen")
            {
                Caption = 'Get posted Whse. Receipt';
                ToolTip = 'Get posted Whse. Receipt';
                Image = PostedReturnReceipt;
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#22615 Pending removal - action will be replaced by new action Get Posted Whse. Receipt';
                ObsoleteTag = '21.3';

                trigger OnAction()
                var
                    PickingProposalMgt_LC: Codeunit "BET FN Picking Proposal Mgt";
                begin
                    Clear(PickingProposalMgt_LC);
                    PickingProposalMgt_LC.PickPropItemPresGetPostedWhsRec(Rec);
                end;
            }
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

#pragma warning disable AL0432
                actionref("Geb. Wareneingang holen_Promoted"; "Geb. Wareneingang holen")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22615 Pending removal - action will be replaced by new action Get Posted Whse. Receipt';
                    ObsoleteTag = '21.3';
                }
#pragma warning restore AL0432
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
            Object_LT.CalcFields("Object Caption")
        else
            Clear(Object_LT);
        SourceTypeDescr_G := Object_LT."Object Caption";
    end;

    var
        SourceTypeDescr_G: Text;
}

