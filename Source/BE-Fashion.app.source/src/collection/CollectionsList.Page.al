page 5138724 "Collections List"
{
    // BEDAV USC 07.10.13 Model Status Matrix wieder eingebaut

    Caption = 'Collection Header';
    CardPageID = Collection;
    Editable = false;
    PageType = List;
    SourceTable = "Collection Header";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                }
                field(Description; Description)
                {
                }
                field(Season; Season)
                {
                }
                field(Status; Status)
                {
                }
                field(Producer; Producer)
                {
                }
                field("Producer Name"; "Producer Name")
                {
                }
                field(Theme; Theme)
                {
                }
                field("Theme Description"; "Theme Description")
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

