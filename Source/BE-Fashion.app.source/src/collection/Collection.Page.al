page 5138726 Collection
{
    Caption = 'Collection';
    PageType = ListPlus;
    SourceTable = "Collection Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; "No.")
                {

                    trigger OnAssistEdit()
                    begin
                        if AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field(Description; Description)
                {
                }
                field("Brand Code"; "Brand Code")
                {
                }
                field(Theme; Theme)
                {
                }
                field("Theme Description"; "Theme Description")
                {
                }
                field(Season; Season)
                {
                }
                field("Program"; "Program")
                {
                }
                field(Status; Status)
                {
                }
                field("Creation Date"; "Creation Date")
                {
                }
            }
            part(MainwareGroupSub; "Collection Line Group Subform")
            {
                Caption = 'Inits';
                SubPageLink = "Collection No." = FIELD("No.");
            }
            part(ItemSub; "Collection Line Item Subform")
            {
                Caption = 'Prototypes';
                SubPageLink = Collection = FIELD("No.");
            }
            group(Details)
            {
                Caption = 'Details';
                field(Producer; Producer)
                {
                }
                field("Producer Name"; "Producer Name")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Collection")
            {
                Caption = '&Collection';
                action("Delivery Date")
                {
                    Caption = 'Delivery Date';
                    Image = Calendar;
                    RunObject = Page "Collection Delivery Terms";
                    RunPageLink = "Collection Code" = FIELD("No.");
                }
                action("Status Controlling")
                {
                    Caption = 'Status Controlling';
                    Image = Status;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        ModelStatusMatrix_LP: Page "Model Status Matrix";
                    begin
                        ModelStatusMatrix_LP.DefCollection("No.");
                        ModelStatusMatrix_LP.RunModal();
                        Clear(ModelStatusMatrix_LP);
                    end;
                }
            }
        }
    }
}

