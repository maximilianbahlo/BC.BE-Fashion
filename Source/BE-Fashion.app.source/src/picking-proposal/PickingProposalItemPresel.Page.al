page 5232724 "Picking Proposal Item Presel."
{
    AutoSplitKey = true;
    Caption = 'Picking Proposal Item Presel.';
    PageType = List;
    SourceTable = "Picking Proposal Item Presel.";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Item No."; "Item No.")
                {
                }
                field("Item No. 2"; "Item No. 2")
                {
                }
                field(Description; Description)
                {
                }
                field("Description 2"; "Description 2")
                {
                    Visible = false;
                }
                field("Variant Code"; "Variant Code")
                {
                    Visible = false;
                }
                field("Size Run"; "Size Run")
                {
                }
                field(Size; Size)
                {
                }
                field("Colour Code"; "Colour Code")
                {
                }
                field("Colour Description"; "Colour Description")
                {
                }
                field("Location Code"; "Location Code")
                {
                }
                field("Source Type Desc."; SourceTypeDescr_G)
                {
                    Caption = 'Source Type Description';
                    Editable = false;
                }
                field("Source Type"; "Source Type")
                {
                    Visible = false;
                }
                field("Source Subtype"; "Source Subtype")
                {
                    Visible = false;
                }
                field("Source No."; "Source No.")
                {
                }
                field("Source Line No."; "Source Line No.")
                {
                }
                field("Created from User"; "Created from User")
                {
                }
                field("Created Date"; "Created Date")
                {
                }
                field("Created Time"; "Created Time")
                {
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
                Caption = 'Get posted Whse. Receipt';
                Image = PostedReturnReceipt;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    PickingProposalMgt_LC: Codeunit "Picking Proposal Mgt.";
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

