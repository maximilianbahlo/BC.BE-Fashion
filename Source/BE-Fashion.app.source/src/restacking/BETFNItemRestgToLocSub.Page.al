/// <summary>
/// [restacking]
/// Modules: 
/// </summary>
page 5581074 "BET FN Item Restg To Loc Sub"
{
    Caption = 'Item Restacking Receiving Locations';
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Item Restg To Loc";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Location Code field.';
                }
                field(Name; Rec.Name)
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Name field.';
                }
                field(Address; Rec.Address)
                {
                    Editable = false;
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Address field.';
                }
                field(City; Rec.City)
                {
                    Editable = false;
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the City field.';
                }
                field("Post Code"; Rec."Post Code")
                {
                    Editable = false;
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Post Code field.';
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    Editable = false;
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Country/Region Code field.';
                }
                field("Source Company"; Rec."Source Company")
                {
                    Editable = false;
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Source Company field.';
                }
                field("Customer Price Group"; Rec."Customer Price Group")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Customer Price Group field.';
                }
                field("Quantity To Receive"; Rec."Quantity To Receive")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Quantity to receive field.';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Item Colours to receive")
            {
                Caption = 'Item Colours to receive';
                Image = AddToHome;
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;
                RunObject = Page "BET FN Item Restg ColourToLocs";
                RunPageLink = "Document No." = FIELD("Document No."),
                              "Location Code" = FIELD("Location Code");
                RunPageView = SORTING("Document No.", "Item No.", Colour, "Location Code");
                ApplicationArea = All;
                ToolTip = 'Item Colours to receive.';
            }
            action("Update sales rate and receiving sequence")
            {
                Caption = 'Update sales rate and receiving sequence';
                Image = UpdateDescription;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                ToolTip = 'Update sales rate and receiving sequence.';

                trigger OnAction()
                var
                    BETFNItemRestgHeader_LT: Record "BET FN Item Restg Header";
                    BETFNItemRestgMgt_LC: Codeunit "BET FN Item Restg Mgt";
                begin
                    Rec.TestField("Document No.");
                    BETFNItemRestgHeader_LT.Get(Rec."Document No.");
                    BETFNItemRestgMgt_LC.UpdateToLocationAVQAndReceivingSequence(BETFNItemRestgHeader_LT, true);
                end;
            }
        }
    }
}

