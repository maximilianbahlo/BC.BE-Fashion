page 5407661 "Posted Logistic Correction"
{
    Caption = 'Posted Logistic Correction';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;
    SourceTable = "Posted Log. Correction Header";

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("No."; "No.")
                {
                    Importance = Promoted;
                }
                field(Description; Description)
                {
                    Importance = Promoted;
                }
                field("Location Code"; "Location Code")
                {
                    Importance = Promoted;
                }
                field("Entry Type"; "Entry Type")
                {
                }
                field("Document Date"; "Document Date")
                {
                    Importance = Additional;
                }
                field("Posting Date"; "Posting Date")
                {
                    Importance = Promoted;
                }
                field("Reason Code"; "Reason Code")
                {
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    Importance = Additional;
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    Importance = Additional;
                }
                field("Gen. Bus. Posting Group"; "Gen. Bus. Posting Group")
                {
                    Importance = Additional;
                }
            }
            part(Zeilen; "Posted Logistic Correction Sub")
            {
                Caption = 'Zeilen';
                SubPageLink = "Document No." = FIELD("No.");
            }
            group(Informationen)
            {
                Editable = false;
                group(Values)
                {
                    Caption = 'Values';
                    field("Qty. Positive Adjustment"; "Qty. Positive Adjustment")
                    {
                        Importance = Promoted;
                    }
                    field("Qty. Negative Adjustment"; "Qty. Negative Adjustment")
                    {
                        Importance = Promoted;
                    }
                }
                group(Created)
                {
                    Caption = 'Created';
                    field("Created by User"; "Created by User")
                    {
                        Editable = false;
                    }
                    field("Creation Date"; "Creation Date")
                    {
                        Editable = false;
                    }
                    field("Creation Time"; "Creation Time")
                    {
                        Editable = false;
                    }
                }
                group(Posted)
                {
                    Caption = 'Posted';
                    field("Posted by User"; "Posted by User")
                    {
                    }
                    field("Posted Date"; "Posted Date")
                    {
                    }
                    field("Posted Time"; "Posted Time")
                    {
                    }
                }
            }
        }
        area(factboxes)
        {
            part(Control63004; "Item Picture Part")
            {
                Provider = Zeilen;
                SubPageLink = "No." = FIELD("Item No.");
            }
            systempart(Control63003; Links)
            {
                Visible = false;
            }
            systempart(Control63002; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action(Dimensions)
            {
                AccessByPermission = TableData Dimension = R;
                Caption = 'Dimensions';
                Image = Dimensions;
                ShortCutKey = 'Shift+Ctrl+D';

                trigger OnAction()
                begin
                    ShowDimensions();
                end;
            }
        }
        area(processing)
        {
            action("&Navigate")
            {
                Caption = '&Navigate';
                Image = Navigate;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    Navigate();
                end;
            }
        }
    }
}

