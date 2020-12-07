/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
page 5232724 "BET FN Pickg Prpsl Item Presel"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    AutoSplitKey = true;
    Caption = 'Picking Proposal Item Presel.';
    PageType = List;
    SourceTable = "BET FN Pickg Prpsl Item Presel";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Item No. 2"; "Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Description 2"; "Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description 2.';
                    Visible = false;
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Variant Code.';
                    Visible = false;
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field("Colour Code"; "Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Code.';
                }
                field("Colour Description"; "Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("Source Type Desc."; SourceTypeDescr_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Type Desc.';
                    Caption = 'Source Type Description';
                    Editable = false;
                }
                field("Source Type"; "Source Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Type.';
                    Visible = false;
                }
                field("Source Subtype"; "Source Subtype")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Subtype.';
                    Visible = false;
                }
                field("Source No."; "Source No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No.';
                }
                field("Source Line No."; "Source Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Line No.';
                }
                field("Created from User"; "Created from User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creating user.';
                }
                field("Created Date"; "Created Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creation date.';
                }
                field("Created Time"; "Created Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Time.';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Geb. Wareneingang holen")
            {
                ApplicationArea = All;
                Caption = 'Get posted Whse. Receipt';
                Tooltip = 'Get posted Whse. Receipt';
                Image = PostedReturnReceipt;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    PickingProposalMgt_LC: Codeunit "BET FN Picking Proposal Mgt";
                begin
                    Clear(PickingProposalMgt_LC);
                    PickingProposalMgt_LC.PickPropItemPresGetPostedWhsRec(Rec);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        Object_LT: Record "Object";
    begin
        if Object_LT.Get(Object_LT.Type::Table, '', "Source Type") then
            Object_LT.CalcFields(Caption)
        else
            Clear(Object_LT);
        SourceTypeDescr_G := Object_LT.Caption;
    end;

    var
        SourceTypeDescr_G: Text;
}

