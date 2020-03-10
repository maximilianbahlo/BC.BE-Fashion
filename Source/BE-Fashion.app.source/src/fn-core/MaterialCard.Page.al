page 5079342 "Material Card"
{
    // BEDAV DAN 15.04.2014 Anpassung für FDOC

    Caption = 'Material Card';
    PageType = ListPlus;
    SourceTable = Material;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Code"; Code)
                {
                    Importance = Promoted;
                }
                field(Description; Description)
                {
                    Importance = Promoted;
                }
                field("Class of Material"; "Class of Material")
                {
                }
                field("Function"; "Function")
                {
                }
                field("Ingredient Content"; "Ingredient Content")
                {
                }
            }
            part(Control5079209; "Material Description")
            {
                SubPageLink = "Source Code" = FIELD(Code);
                SubPageView = SORTING(Type, "Source Code", "Line No.")
                              WHERE(Type = CONST(Material));
            }
        }
        area(factboxes)
        {
            part(Control5079207; "Material Picture Part")
            {
                SubPageLink = Code = FIELD(Code);
            }
            systempart(Control5079206; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Material")
            {
                Caption = '&Material';
                action("&External Procedures")
                {
                    Caption = '&External Procedures';
                    Image = ExternalDocument;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        FashionDocumentMgt_LC: Codeunit "Fashion Document Mgt.";
                        RecordRef_LRR: RecordRef;
                    begin
                        // Fashion FDOC ...
                        RecordRef_LRR.GetTable(Rec);
                        FashionDocumentMgt_LC.EditFashionDocuments(RecordRef_LRR);
                        // ...Fashion FDOC
                    end;
                }
                action("&Season colours")
                {
                    Caption = '&Season colours';
                    Image = Category;
                    RunObject = Page "Material Season Colours";
                    RunPageLink = "Material Code" = FIELD(Code);
                    RunPageView = SORTING("Material Code", Season, "Colour Description");
                }
                action("&Producer")
                {
                    Caption = '&Producer';
                    Image = Vendor;
                    RunObject = Page "Material Producer";
                    RunPageLink = Type = CONST(Material),
                                  Code = FIELD(Code);
                    RunPageView = SORTING(Type, Code, "Start Date");
                }
            }
        }
    }
}

