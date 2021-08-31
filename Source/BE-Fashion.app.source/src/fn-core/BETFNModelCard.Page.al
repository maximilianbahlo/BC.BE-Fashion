/// <summary>
/// 
/// 
/// Modules: [fn-core]
/// </summary>
page 5138671 "BET FN Model Card"
{
    // Fashion TB (Textbausteine)
    // Fashion PK
    // 
    // BEDAV USC 29.08.13 Filtergroup und Filter im OnOpenPage-Trigger entfernt
    // BEDAV BSF 31.03.2014 - neue Action "VK-Preisliste ausgeben"
    // BEDAV DAN 15.04.2014 Anpassung für [fashion-documents]
    // BEDAV USC 03.07.2014 neue Action - RelatedInformation - Pflegesymbole
    // BEDAV USC 18.09.15 - OptionCaptionML bei Feld "Replenishment System" auf Default zurückgesetzt (Sharepoint Fehler ID 543)
    // BEDAV USC 18.09.15 - fehlende Images für ActionButtons ergänzt (Sharepoint Fehler ID 542)
    // BEDAV LT 02.03.16 Lagerplatzinhalte
    // BEDAV USC 24.05.16 Anpassung Action Create Lots
    // BEDAV DAN 11.11.16 Bild umgestellt auf Page Item Picture Part
    // BEDAV FD 31.01.17 #646 CaptionClass von Feld verwenden
    // BEDAV YB 23.02.17 - Fashion Cloud
    // beterna YB 04.04.17 Fashion Cloud Objekte und Variablen eingefügt
    // beterna YB 07.04.17 Action Fashion Cloud Info eingefügt
    // beterna YB 10.04.17 Steuerungsvariable für Fashion Cloud Daten
    // beterna FD 26.06.17  - #865 Modellkarte aufräumen/restrukturieren
    // beterna DAN 27.07.17 #896 Überarbeitung FN-Dokumentverwaltung - Anzeige Artikel- oder Farbbild
    // beterna MTH 11.09.18 KBS div. Felder eingeblendet
    // beterna KWE 26.07.2019 - Create &EAN Numbers.OnAction() ItemFunctions_LC verwendet

    UsageCategory = None;
    Caption = 'Model Card';
    DataCaptionFields = "No.", Description;
    PageType = Card;
    PromotedActionCategories = 'New,Process,Report,Model,Item,Export';
    RefreshOnActivate = true;
    SourceTable = Item;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control5079244)
                {
                    ShowCaption = false;
                    field("No."; Rec."No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the No.';
                        Importance = Promoted;

                        trigger OnAssistEdit()
                        begin
                            if Rec.AssistEdit() then
                                CurrPage.Update();
                        end;
                    }
                    field("No. 2"; Rec."No. 2")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the No. 2.';
                    }
                    field(Description; Rec.Description)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Description.';
                        ColumnSpan = 2;
                        Importance = Promoted;
                    }
                    field("Description 2"; Rec."Description 2")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Description 2.';
                        ColumnSpan = 2;
                    }
                    field("Item Type"; Rec."BET FN Item Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item Type.';
                    }
                }
                group(Control5079245)
                {
                    ShowCaption = false;
                    field("Search Description"; Rec."Search Description")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Search Description.';
                        ColumnSpan = 2;
                        Importance = Promoted;
                    }
                }
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if model is blocked.';
                }
                field("Last Date Modified"; Rec."Last Date Modified")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the last modification date.';
                    Importance = Promoted;
                }
            }
            group(Waregroups)
            {
                Caption = 'Waregroups';
                group(Division)
                {
                    Caption = 'Division';
                    field(Control5079233; Rec."BET FN Division")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Division.';
                    }
                    field("Division Description"; Rec."BET FN Division Description")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Division Description.';
                        Importance = Promoted;
                    }
                }
                group("Main Waregroup")
                {
                    Caption = 'Main Waregroup';
                    field(Control5079230; Rec."BET FN Main Waregroup")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Main Waregroup.';
                    }
                    field("Main Waregroup Description"; Rec."BET FN Main Waregroup Desc")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Main Waregroup Description.';
                        Importance = Promoted;
                    }
                }
                group("Item Category")
                {
                    Caption = 'Item Category';
                    field("Item Category Code"; Rec."Item Category Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item Category Code.';
                    }
                    field("Item Category Description"; Rec."BET FN Item Category Desc")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item Category Description.';
                        Importance = Promoted;
                    }
                }
            }
            group("Main Properties")
            {
                Caption = 'Main Properties';
                field(Season; Rec."BET FN Season")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season.';
                    Importance = Promoted;
                }
                field(Collection; Rec."BET FN Collection")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Collection.';
                }
                field("Collection Description"; Rec."BET FN Collection Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Collection Description.';
                    Importance = Promoted;
                }
                field("Main Material"; Rec."BET FN Main Material")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Main Material.';
                }
                field("Ident Numbers Type"; Rec."BET FN Identification Nos Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ident Numbers Type.';
                }
                field("Target Group"; Rec."BET FN Target Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Target Group.';
                }
                field("Price Level"; Rec."BET FN Price Level")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Price Level.';
                }
                field("Set Item"; Rec."BET FN Set Item")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the item is a set item.';
                }
                field(Ingredient; Rec."BET FN Ingredient")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the item is an ingredient.';
                }
                field("Model Status"; Rec."BET FN Model Status")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Model Status.';
                    Importance = Promoted;
                }
                group(Brand)
                {
                    Caption = 'Brand Code';
                    field(Control5079214; Rec."BET FN Brand")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Brand.';
                        ColumnSpan = 2;
                        Importance = Promoted;
                    }
                    field("Brand Description"; Rec."BET FN Brand Description")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Brand Description.';
                    }
                }
            }
            group(Invoicing)
            {
                Caption = 'Invoicing';
                field("Costing Method"; Rec."Costing Method")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Costing Method.';
                    Importance = Promoted;
                }
                field("Base Unit of Measure"; Rec."Base Unit of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Base Unit of Measure.';
                    Importance = Promoted;
                }
                field("Sales Unit of Measure"; Rec."Sales Unit of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit of Measure for Sales.';
                }
                field("Purch. Unit of Measure"; Rec."Purch. Unit of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit of Measure for Purchases.';
                }
            }
            group(Replenishment)
            {
                Caption = 'Replenishment';
                field("Replenishment System"; Rec."Replenishment System")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Replenishment System.';
                    Importance = Promoted;
                }
                field("Replenishment by"; Rec."BET FN Replenishment By")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies how the item is Replenished.';
                }
                field("NOS Order Limit Quantity"; Rec."BET FN NOS Order Limit Qty")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the NOS Order Limit Quantity.';
                }
                field("NOS Pick Quantity"; Rec."BET FN NOS Pick Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the NOS Pick Quantity.';
                }
                field("Depository Item"; Rec."BET FN Depository Item")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the item is a Depository Item.';
                }
                group(Control5079262)
                {
                    Caption = 'Production';
                    field("Production BOM No."; Rec."Production BOM No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Production BOM No.';
                    }
                    field("Providing Unit of Measure"; Rec."BET FN Providing Unit Of Meas")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Providing Unit of Measure.';
                        Editable = Rec."BET FN Ingredient";
                    }
                }
                group(Vendor)
                {
                    Caption = 'Vendor';
                    field("Vendor No."; Rec."Vendor No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Vendor No.';
                        ColumnSpan = 1;
                    }
                    field("Vendor Name"; Rec."BET FN Vendor Name")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Vendor Name.';
                        Caption = 'Vendor Name';
                        ColumnSpan = 2;
                        Importance = Promoted;
                    }
                    field("Vendor Item No."; Rec."Vendor Item No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Vendor Item No.';
                        ColumnSpan = 3;
                        Importance = Promoted;
                    }
                }
            }
            group("Foreign Trade")
            {
                Caption = 'Foreign Trade';
                field("Tariff No."; Rec."Tariff No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tariff No.';
                    Importance = Promoted;
                }
                field("Country/Region of Origin Code"; Rec."Country/Region of Origin Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Country/Region of Origin Code.';
                    Importance = Promoted;
                }
                field("Country/Region Purchased Code"; Rec."Country/Region Purchased Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Country/Region Purchased Code.';
                }
                field("Net Weight"; Rec."Net Weight")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Net Weight.';
                    Importance = Promoted;
                }
                field("Gross Weight"; Rec."Gross Weight")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gross Weight.';
                    Importance = Promoted;
                }
            }
            group(Dimensions)
            {
                Caption = 'Dimensions';
                group(Control1117300043)
                {
                    ShowCaption = false;
                    field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Global Dimension 1 Code.';
                    }
                    field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Global Dimension 2 Code.';
                    }
                }
                group(Control1117300044)
                {
                    ShowCaption = false;
                    field(FDim1; Rec."BET FN FDim1")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Fashion Dimension 1.';
                        Editable = FDim1Editable;
                    }
                    field("FDim1 Description"; Rec."BET FN FDim1 Description")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Fashion Dimension 1 Description.';
                    }
                    field(FDim2; Rec."BET FN FDim2")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Fashion Dimension 2.';
                        Editable = FDim2Editable;
                    }
                    field("FDim2 Description"; Rec."BET FN FDim2 Description")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Fashion Dimension 2 Description.';
                    }
                    field(FDim3; Rec."BET FN FDim3")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Fashion Dimension 3.';
                        Editable = FDim3Editable;
                    }
                    field("FDim3 Description"; Rec."BET FN FDim3 Description")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Fashion Dimension 3 Description.';
                    }
                    field(FDim4; Rec."BET FN FDim4")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Fashion Dimension 4.';
                        Editable = FDim4Editable;
                    }
                    field("FDim4 Description"; Rec."BET FN FDim4 Description")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Fashion Dimension 4 Description.';
                    }
                    field(FDim5; Rec."BET FN FDim5")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Fashion Dimension 5.';
                        Editable = FDim5Editable;
                    }
                    field("FDim5 Description"; Rec."BET FN FDim5 Description")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Fashion Dimension 5 Description.';
                    }
                    field(FDim6; Rec."BET FN FDim6")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Fashion Dimension 6.';
                        Editable = FDim6Editable;
                    }
                    field("FDim6 Description"; Rec."BET FN FDim6 Description")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Fashion Dimension 6 Description.';
                    }
                    field(FDim7; Rec."BET FN FDim7")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Fashion Dimension 7.';
                        Editable = FDim7Editable;
                    }
                    field("FDim7 Description"; Rec."BET FN FDim7 Description")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Fashion Dimension 7 Description.';
                    }
                    field(FDim8; Rec."BET FN FDim8")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Fashion Dimension 8.';
                        Editable = FDim8Editable;
                    }
                    field("FDim8 Description"; Rec."BET FN FDim8 Description")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Fashion Dimension 8 Description.';
                    }
                    field(FDim9; Rec."BET FN FDim9")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Fashion Dimension 9.';
                        Editable = FDim9Editable;
                    }
                    field("FDim9 Description"; Rec."BET FN FDim9 Description")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Fashion Dimension 9 Description.';
                    }
                    field(FDim10; Rec."BET FN FDim10")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Fashion Dimension 10.';
                        Editable = FDim10Editable;
                    }
                    field("FDim10 Description"; Rec."BET FN FDim10 Description")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Fashion Dimension 10 Description.';
                    }
                }
            }
        }
        area(factboxes)
        {
            part(Control1117300138; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("No.");
                SubPageView = SORTING("No.");
            }
            part(Control1901181707; "BET FN Model Variants FactB")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("No.");
                Visible = true;
            }
            part(Control1117300010; "BET FN Model Assgd Colrs FactB")
            {
                ApplicationArea = All;
                SubPageLink = "Item No." = FIELD("No.");
            }
            part(Control1117300018; "BET FN Assgd Wshg Lbls FactB")
            {
                ApplicationArea = All;
                SubPageLink = "Item No." = FIELD("No.");
            }
            part("Quality Checks"; "BET FN Quality Check Ovv FactB")
            {
                ApplicationArea = All;
                Caption = 'Quality Checks';
                SubPageLink = "Item No." = FIELD("No.");
            }
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Model")
            {
                Caption = '&Model';
                action(ExtDocsNew)
                {
                    ApplicationArea = All;
                    Caption = '&External Documents';
                    Tooltip = 'Open the list of attached external documents.';
                    Image = NewSparkle;
                    Promoted = true;
                    PromotedCategory = Category4;
                    Visible = ExtDocsNewVisible_G;

                    trigger OnAction()
                    var
                        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                        RecordRef_LRR: RecordRef;
                    begin
                        // [fashion-documents] ...
                        RecordRef_LRR.GetTable(Rec);
                        FashionDocumentMgt_LC.EditFashionDocuments(RecordRef_LRR);
                        // ...[fashion-documents]
                    end;
                }
                action(ExtDocs)
                {
                    ApplicationArea = All;
                    Caption = '&External Documents';
                    Tooltip = 'Open the list of attached external documents.';
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Category4;
                    Visible = ExtDocsVisible_G;

                    trigger OnAction()
                    var
                        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                        RecordRef_LRR: RecordRef;
                    begin
                        // [fashion-documents] ...
                        RecordRef_LRR.GetTable(Rec);
                        FashionDocumentMgt_LC.EditFashionDocuments(RecordRef_LRR);
                        // ...[fashion-documents]
                    end;
                }
                action(ProcessChainNew)
                {
                    ApplicationArea = All;
                    Caption = 'Process Chain';
                    Tooltip = 'Process Chain';
                    Image = NewSparkle;
                    Promoted = true;
                    PromotedCategory = Category4;
                    Visible = ProcessChainNewVisible_G;

                    trigger OnAction()
                    var
                        ProcessChainHeader_LT: Record "BET FN Process Chain Header";
                    begin
                        ProcessChainHeader_LT.Reset();
                        ProcessChainHeader_LT.SetCurrentKey("Item No.");
                        ProcessChainHeader_LT.SetRange("Item No.", Rec."No.");
                        if not ProcessChainHeader_LT.FindFirst() then begin
                            ProcessChainHeader_LT.Init();
                            ProcessChainHeader_LT."No." := '';
                            ProcessChainHeader_LT."Item No." := Rec."No.";
                            ProcessChainHeader_LT.Insert(true);
                        end;
                        Commit();
                        Page.RunModal(Page::"BET FN Process Chain List", ProcessChainHeader_LT);
                    end;
                }
                action(ProcessChain)
                {
                    ApplicationArea = All;
                    Caption = 'Process Chain';
                    Tooltip = 'Process Chain';
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "BET FN Process Chain List";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.");
                    Visible = ProcessChainVisible_G;
                }
                action(PropertiesNew)
                {
                    ApplicationArea = All;
                    Caption = '&Properties';
                    Tooltip = 'Properties';
                    Image = NewSparkle;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "BET FN Model Property";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.", "Line No.");
                    Visible = PropertiesNewVisible_G;
                }
                action(Properties)
                {
                    ApplicationArea = All;
                    Caption = '&Properties';
                    Tooltip = 'Properties';
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "BET FN Model Property";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.", "Line No.");
                    Visible = PropertiesVisible_G;
                }
                action(MaterialNew)
                {
                    ApplicationArea = All;
                    Caption = '&Main Material';
                    Tooltip = 'Main Material';
                    Image = NewSparkle;
                    Promoted = true;
                    PromotedCategory = Category4;
                    Visible = MaterialNewVisible_G;

                    trigger OnAction()
                    begin
                        Rec.TestField("BET FN Main Material");
                    end;
                }
                action(Material)
                {
                    ApplicationArea = All;
                    Caption = '&Main Material';
                    Tooltip = 'Main Material';
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "BET FN Material Card";
                    RunPageLink = Code = FIELD("BET FN Main Material");
                    Visible = MaterialVisible_G;
                }
                group("Colour Matri&x")
                {
                    Caption = 'Colour Matri&x';
                    Image = Category;
                    action(ColourPosNew)
                    {
                        ApplicationArea = All;
                        Caption = 'Colour &Positions';
                        Tooltip = 'Colour &Positions';
                        Image = NewSparkle;
                        Promoted = true;
                        PromotedCategory = Category4;
                        RunObject = Page "BET FN Colour Position";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Colour Position");
                        Visible = ColourPosnewVisible_G;
                    }
                    action(ColourPos)
                    {
                        ApplicationArea = All;
                        Caption = 'Colour &Positions';
                        Tooltip = 'Colour Positions';
                        Image = Approve;
                        Promoted = true;
                        PromotedCategory = Category4;
                        RunObject = Page "BET FN Colour Position";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Colour Position");
                        Visible = ColourPosVisible_G;
                    }
                    action(ColourMatrixNew)
                    {
                        ApplicationArea = All;
                        Caption = 'Colour Matri&x';
                        Tooltip = 'Colour Matrix';
                        Image = NewSparkle;
                        Promoted = true;
                        PromotedCategory = Category4;
                        RunObject = Page "BET FN Colour Position Matrix";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", Colour, "Line No.");
                        Visible = ColourMatrixNewVisible_G;
                    }
                    action(ColourMatrix)
                    {
                        ApplicationArea = All;
                        Caption = 'Colour Matri&x';
                        Tooltip = 'Colour Matrix';
                        Image = Approve;
                        Promoted = true;
                        PromotedCategory = Category4;
                        RunObject = Page "BET FN Colour Position Matrix";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", Colour, "Line No.");
                        Visible = ColourMatrixVisible_G;
                    }
                }
                group(Admeasurements)
                {
                    Caption = 'Admeasurements';
                    Image = Column;
                    action(AdmScaleDesignNew)
                    {
                        ApplicationArea = All;
                        Caption = '&Design';
                        Tooltip = 'Design';
                        Image = NewSparkle;
                        Promoted = true;
                        PromotedCategory = Category4;
                        Visible = AdmScaleDesignNewVisible_G;

                        trigger OnAction()
                        var
                            AdmScale_LT: Record "BET FN Admeasurement Scale";
                            SizeRunsAssi_LT: Record "BET FN Size Runs Assigned";
                        begin
                            SizeRunsAssi_LT.Reset();
                            SizeRunsAssi_LT.SetCurrentKey("Item No.");
                            SizeRunsAssi_LT.SetRange("Item No.", Rec."No.");
                            if not SizeRunsAssi_LT.IsEmpty() then;

                            AdmScale_LT.Reset();
                            AdmScale_LT.SetRange("Item No.", Rec."No.");
                            if AdmScale_LT.IsEmpty() then
                                AdmScale_LT.CreateAdmeasurement(Rec);
                        end;
                    }
                    action(AdmScaleDesign)
                    {
                        ApplicationArea = All;
                        Caption = '&Design';
                        Tooltip = 'Design';
                        Image = Approve;
                        Promoted = true;
                        PromotedCategory = Category4;
                        RunObject = Page "BET FN Admeasurement Scale Lt";
                        RunPageLink = "Item No." = FIELD("No.");
                        Visible = AdmScaleDesignVisible_G;
                    }
                    action(AdmScaleMonitoringNew)
                    {
                        ApplicationArea = All;
                        Caption = 'Monitoring';
                        Tooltip = 'Monitoring';
                        Image = NewSparkle;
                        Promoted = true;
                        PromotedCategory = Category4;
                        Visible = AdmScaleMonitoringNewVisible_G;

                        trigger OnAction()
                        var
                            AdmeasProdDevelopm_LT: Record "BET FN Admeas Prod Dvlpmt";
                        begin
                            AdmeasProdDevelopm_LT.CreateAdmeasurement(Rec);
                        end;
                    }
                    action(AdmScaleMonitoring)
                    {
                        ApplicationArea = All;
                        Caption = '&Monitoring';
                        Tooltip = 'Monitoring';
                        Image = Approve;
                        Promoted = true;
                        PromotedCategory = Category4;
                        RunObject = Page "BET FN Admeas Prod Dvlpmt Lt";
                        RunPageLink = "Item No." = FIELD("No.");
                        Visible = AdmScaleMonitoringVisible_G;
                    }
                }
                action(Calc)
                {
                    ApplicationArea = All;
                    Caption = 'Calculations';
                    Tooltip = 'Calculations';
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "BET FN Calculation List";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.", Season);
                    Visible = CalcVisible_G;
                }
            }
            group("&Item")
            {
                Caption = 'Item';
                action("&Item Card")
                {
                    ApplicationArea = All;
                    Caption = 'Item Card';
                    ToolTip = 'View and edit detailed information for the item.';
                    Image = ViewPage;
                    Promoted = true;
                    PromotedCategory = Category5;
                    RunObject = Page "Item Card";
                    RunPageLink = "No." = FIELD("No.");
                }
                action("Show Picture")
                {
                    ApplicationArea = All;
                    Caption = 'Show Picture';
                    Tooltip = 'Show Picture';
                    Image = Picture;
                    Promoted = true;
                    PromotedCategory = Category5;
                    RunObject = Page "BET FN Model Picture";
                    RunPageLink = "No." = FIELD("No.");
                }
                group("E&ntries")
                {
                    Caption = 'Entries';
                    Image = Entries;
                    action("Ledger E&ntries")
                    {
                        ApplicationArea = All;
                        Caption = 'Ledger E&ntries';
                        ToolTip = 'View the history of transactions that have been posted for the selected record.';
                        Image = ItemLedger;
                        RunObject = Page "Item Ledger Entries";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.")
                                      ORDER(Descending);
                        ShortCutKey = 'Ctrl+F7';
                    }
                    action("&Reservation Entries")
                    {
                        ApplicationArea = All;
                        Caption = '&Reservation Entries';
                        Tooltip = 'View all reservations that are made for the item, either manually or automatically.';
                        Image = ReservationLedger;
                        RunObject = Page "Reservation Entries";
                        RunPageLink = "Reservation Status" = CONST(Reservation),
                                      "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Variant Code", "Location Code", "Reservation Status");
                    }
                    action("&Phys. Inventory Ledger Entries")
                    {
                        ApplicationArea = Warehouse;
                        Caption = '&Phys. Inventory Ledger Entries';
                        Tooltip = 'View how many units of the item you had in stock at the last physical count.';
                        Image = PhysicalInventoryLedger;
                        RunObject = Page "Phys. Inventory Ledger Entries";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.");
                    }
                    action("&Value Entries")
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = '&Value Entries';
                        ToolTip = 'View the history of posted amounts that affect the value of the item. Value entries are created for every transaction with the item.';
                        Image = ValueLedger;
                        RunObject = Page "Value Entries";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.");
                    }
                    action("Warehouse Entries")
                    {
                        ApplicationArea = Warehouse;
                        Caption = 'Warehouse Entries';
                        ToolTip = 'View the history of quantities that are registered for the item in warehouse activities. ';
                        Image = Warehouse;
                        RunObject = Page "Warehouse Entries";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Location Code", "Variant Code", "Bin Type Code", "Unit of Measure Code", "Lot No.", "Serial No.", Dedicated);
                    }
                    action("Stock Value Entry")
                    {
                        ApplicationArea = All;
                        Caption = 'Stock Value Entries';
                        Tooltip = 'Stock Value Entries';
                        Image = CostLedger;
                        RunObject = Page "BET FN Stock Value Entries";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.");
                    }
                    action("Item &Tracking Entries")
                    {
                        ApplicationArea = All;
                        Caption = 'Item &Tracking Entries';
                        ToolTip = 'View serial or lot numbers that are assigned to items.';
                        Image = ItemTrackingLedger;

                        trigger OnAction()
                        var
                            ItemTrackingDocMgt: Codeunit "Item Tracking Doc. Management";
                        begin
                            ItemTrackingDocMgt.ShowItemTrackingForEntity(3, Rec."No.", '', '', '');
                        end;
                    }
                    action("Application Worksheet")
                    {
                        ApplicationArea = All;
                        Caption = 'Application Worksheet';
                        ToolTip = 'Edit item applications that are automatically created between item ledger entries during item transactions. Use special functions to manually undo or change item application entries.';
                        Image = ApplicationWorksheet;
                        RunObject = Page "Application Worksheet";
                    }
                    action("Deducer Entries")
                    {
                        ApplicationArea = All;
                        Caption = 'Deducer Entries';
                        Tooltip = 'Deducer Entries';
                        Image = ValueLedger;
                        RunObject = Page "BET FN Price Mgt Entries";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Entry No.");
                    }
                    action("Sales Bonus Entries")
                    {
                        ApplicationArea = All;
                        Caption = 'Sales Bonus Entries';
                        Tooltip = 'Sales Bonus Entries';
                        Image = EntriesList;
                        RunObject = Page "BET FN Sales Bonus Entries";
                        RunPageLink = "Item No." = FIELD("No.");
                    }
                    action("Correction Entries")
                    {
                        ApplicationArea = All;
                        Caption = 'Correction Entries';
                        Tooltip = 'Correction Entries';
                        Image = EntriesList;
                        RunObject = Page "BET FN Correction Entry Item";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Correction Done");
                    }
                }
                group(Statistics)
                {
                    Caption = 'Statistics';
                    Image = Statistics;
                    action(Action1117300147)
                    {
                        ApplicationArea = All;
                        Caption = 'Statistics';
                        ToolTip = 'View statistical information, such as the value of posted entries, for the record.';
                        Image = Statistics;
                        Promoted = true;
                        PromotedCategory = Category5;
                        ShortCutKey = 'F7';

                        trigger OnAction()
                        var
                            ItemStatistics_LP: Page "Item Statistics";
                        begin
                            ItemStatistics_LP.SetItem(Rec);
                            ItemStatistics_LP.RunModal();
                        end;
                    }
                    action("Entry Statistics")
                    {
                        ApplicationArea = All;
                        Caption = 'Entry Statistics';
                        ToolTip = 'View statistics for item ledger entries.';
                        Image = EntryStatistics;
                        RunObject = Page "Item Entry Statistics";
                        RunPageLink = "No." = FIELD("No."),
                                      "Date Filter" = FIELD("Date Filter"),
                                      "Global Dimension 1 Filter" = FIELD("Global Dimension 1 Filter"),
                                      "Global Dimension 2 Filter" = FIELD("Global Dimension 2 Filter"),
                                      "Location Filter" = FIELD("Location Filter"),
                                      "Drop Shipment Filter" = FIELD("Drop Shipment Filter"),
                                      "Variant Filter" = FIELD("Variant Filter");
                    }
                    action("T&urnover")
                    {
                        ApplicationArea = All;
                        Caption = 'Turnover';
                        ToolTip = 'View a detailed account of item turnover by periods after you have set the relevant filters for location and variant.';
                        Image = Turnover;
                        RunObject = Page "Item Turnover";
                        RunPageLink = "No." = FIELD("No."),
                                      "Global Dimension 1 Filter" = FIELD("Global Dimension 1 Filter"),
                                      "Global Dimension 2 Filter" = FIELD("Global Dimension 2 Filter"),
                                      "Location Filter" = FIELD("Location Filter"),
                                      "Drop Shipment Filter" = FIELD("Drop Shipment Filter"),
                                      "Variant Filter" = FIELD("Variant Filter");
                    }
                }
                group(Inventory)
                {
                    Caption = 'Inventory';
                    Image = Inventory;
                    action("Items by Location")
                    {
                        ApplicationArea = All;
                        Caption = 'Items by Location';
                        Tooltip = 'Items by Location';
                        Image = ItemAvailbyLoc;

                        trigger OnAction()
                        var
                            ItemsByLocation: Page "Items by Location";
                        begin
                            ItemsByLocation.SetRecord(Rec);
                            ItemsByLocation.Run();
                        end;
                    }
                    action("Items by colours and sizes")
                    {
                        ApplicationArea = All;
                        Caption = 'Items by colours and sizes';
                        Tooltip = 'Items by colours and sizes';
                        Image = ItemTrackingLines;
                        Promoted = true;
                        PromotedCategory = Category5;
                        trigger OnAction()
                        var
                            BETFNInventoryMatrix_LP: Page "BET FN Inventory Matrix";
                        begin
                            BETFNInventoryMatrix_LP.SetItemNoFilter(rec."No.");
                            BETFNInventoryMatrix_LP.SetOnlyItemWithInv(true);
                            BETFNInventoryMatrix_LP.Run();
                        end;
                    }
                    action("Advanced Inventory Information")
                    {
                        ApplicationArea = All;
                        Caption = 'Advanced Inventory Information';
                        Tooltip = 'Advanced Inventory Information';
                        Image = ItemTracing;
                        Promoted = true;
                        PromotedCategory = Category5;

                        trigger OnAction()
                        var
                            AdvancedInventoryInformation_LP: Page "BET FN Advanced Inventory Info";
                        begin
                            Clear(AdvancedInventoryInformation_LP);
                            AdvancedInventoryInformation_LP.SetItemFilter(Rec."No.");
                            AdvancedInventoryInformation_LP.Run();
                        end;
                    }
                }
                group("Item Availability by")
                {
                    Caption = 'Item Availability by';
                    Image = AvailableToPromise;
                    action("<Action110>")
                    {
                        ApplicationArea = All;
                        Caption = 'Event';
                        Tooltip = 'Event';
                        Image = "Event";

                        trigger OnAction()
                        begin
                            ItemAvailabilityFormsMgt_GC.ShowItemAvailFromItem(Rec, ItemAvailabilityFormsMgt_GC.ByEvent());
                        end;
                    }
                    action(Period)
                    {
                        ApplicationArea = All;
                        Caption = 'Period';
                        Tooltip = 'Period';
                        Image = ItemAvailabilitybyPeriod;
                        RunObject = Page "Item Availability by Periods";
                        RunPageLink = "No." = FIELD("No."),
                                      "Global Dimension 1 Filter" = FIELD("Global Dimension 1 Filter"),
                                      "Global Dimension 2 Filter" = FIELD("Global Dimension 2 Filter"),
                                      "Location Filter" = FIELD("Location Filter"),
                                      "Drop Shipment Filter" = FIELD("Drop Shipment Filter"),
                                      "Variant Filter" = FIELD("Variant Filter");
                    }
                    action("Item Variant")
                    {
                        ApplicationArea = All;
                        Caption = 'Item Variant';
                        Tooltip = 'Item Variant';
                        Image = ItemAvailability;
                        RunObject = Page "Item Availability by Variant";
                        RunPageLink = "No." = FIELD("No."),
                                      "Global Dimension 1 Filter" = FIELD("Global Dimension 1 Filter"),
                                      "Global Dimension 2 Filter" = FIELD("Global Dimension 2 Filter"),
                                      "Location Filter" = FIELD("Location Filter"),
                                      "Drop Shipment Filter" = FIELD("Drop Shipment Filter"),
                                      "Variant Filter" = FIELD("Variant Filter");
                    }
                    action(Location)
                    {
                        ApplicationArea = All;
                        Caption = 'Location';
                        Tooltip = 'Location';
                        Image = ItemAvailbyLoc;
                        RunObject = Page "Item Availability by Location";
                        RunPageLink = "No." = FIELD("No."),
                                      "Global Dimension 1 Filter" = FIELD("Global Dimension 1 Filter"),
                                      "Global Dimension 2 Filter" = FIELD("Global Dimension 2 Filter"),
                                      "Location Filter" = FIELD("Location Filter"),
                                      "Drop Shipment Filter" = FIELD("Drop Shipment Filter"),
                                      "Variant Filter" = FIELD("Variant Filter");
                    }
                    action("BOM Level")
                    {
                        ApplicationArea = All;
                        Caption = 'BOM Level';
                        Tooltip = 'BOM Level';
                        Image = BOMLevel;

                        trigger OnAction()
                        begin
                            ItemAvailabilityFormsMgt_GC.ShowItemAvailFromItem(Rec, ItemAvailabilityFormsMgt_GC.ByBOM());
                        end;
                    }
                    action(Timeline)
                    {
                        ApplicationArea = All;
                        Caption = 'Timeline';
                        Tooltip = 'Timeline';
                        Image = Timeline;

                        trigger OnAction()
                        begin
                            Rec.ShowTimelineFromItem(Rec);
                        end;
                    }
                    action(Calculated)
                    {
                        ApplicationArea = All;
                        Caption = 'Calculated';
                        Tooltip = 'Calculated';
                        Image = ItemAvailability;
                        Promoted = true;
                        PromotedCategory = Category5;
                        RunObject = Page "BET FN Whole Sale Availability";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Colour Code");
                    }
                    action("<Item Availibility Matrix>")
                    {
                        ApplicationArea = All;
                        Caption = 'Item Availibility Matrix';
                        Tooltip = 'Item Availibility Matrix';
                        Image = CalculateLines;
                        Promoted = true;
                        PromotedCategory = Category5;

                        trigger OnAction()
                        var
                            ItemAvailabilityMatrix_LP: Page "BET FN Item Availability Mtx";
                        begin
                            Clear(ItemAvailabilityMatrix_LP);
                            ItemAvailabilityMatrix_LP.SetItemNoFilter(Rec."No.");
                            ItemAvailabilityMatrix_LP.RunModal();
                        end;
                    }
                }
                action("Co&mments")
                {
                    ApplicationArea = All;
                    Caption = 'Co&mments';
                    ToolTip = 'View or add comments for the record.';
                    Image = ViewComments;
                    RunObject = Page "Comment Sheet";
                    RunPageLink = "Table Name" = CONST(Item),
                                  "No." = FIELD("No.");
                }
                group("Item Details")
                {
                    Caption = 'Item Details';
                    Image = ViewDetails;
                    action(Colours)
                    {
                        ApplicationArea = All;
                        Caption = 'Colours';
                        Tooltip = 'Colours';
                        Image = Category;
                        RunObject = Page "BET FN Assigned Colours";
                        RunPageLink = "Item No." = FIELD("No.");
                    }
                    action("Size Runs")
                    {
                        ApplicationArea = All;
                        Caption = 'Size Runs';
                        Tooltip = 'Size Runs';
                        Image = ShowMatrix;
                        RunObject = Page "BET FN Assigned Size Runs";
                        RunPageLink = "Item No." = FIELD("No.");
                    }
                    action(Lots)
                    {
                        ApplicationArea = All;
                        Caption = 'Lots';
                        Tooltip = 'Lots';
                        Image = Lot;
                        RunObject = Page "BET FN Lot List";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Lot Code");
                    }
                    action("Ident Nos.")
                    {
                        ApplicationArea = All;
                        Caption = 'Ident Nos.';
                        Tooltip = 'Ident Nos.';
                        Image = SerialNo;
                        RunObject = Page "BET FN Identification Nos Lt";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.");
                    }
                    action(EAN)
                    {
                        ApplicationArea = All;
                        Caption = 'EAN';
                        Tooltip = 'EAN';
                        Image = BarCode;
                        RunObject = Page "BET FN EAN List";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.");
                    }
                    action("&Oversizes")
                    {
                        ApplicationArea = All;
                        Caption = '&Oversizes';
                        Tooltip = 'Oversizes';
                        Image = Segment;
                        RunObject = Page "BET FN Item Oversizes";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Size Run", Size);
                    }
                    action("Retail Actions")
                    {
                        ApplicationArea = All;
                        Caption = 'Retail Actions';
                        Tooltip = 'Retail Actions';
                        Image = "Action";
                        RunObject = Page "BET FN Retail Actions";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", Action);
                    }
                    action("&Units of Measure")
                    {
                        ApplicationArea = All;
                        Caption = '&Units of Measure';
                        ToolTip = 'Set up the different units that the item can be traded in, such as piece, box, or hour.';
                        Image = UnitOfMeasure;
                        RunObject = Page "Item Units of Measure";
                        RunPageLink = "Item No." = FIELD("No.");
                    }
                    action("Va&riants")
                    {
                        ApplicationArea = All;
                        Caption = 'Va&riants';
                        ToolTip = 'View or edit the item''s variants. Instead of setting up each color of an item as a separate item, you can set up the various colors as variants of the item.';
                        Image = ItemVariant;
                        RunObject = Page "Item Variants";
                        RunPageLink = "Item No." = FIELD("No.");
                    }
                    action("Washing Labels")
                    {
                        ApplicationArea = All;
                        Caption = 'Washing Labels';
                        Tooltip = 'Washing Labels';
                        Image = Picture;
                        RunObject = Page "BET FN Assigned Washing Labels";
                        RunPageLink = "Item No." = FIELD("No.");
                    }
                    action("&Keep in Stock Quantities")
                    {
                        ApplicationArea = All;
                        Caption = '&Keep in Stock Quantities';
                        Tooltip = 'Keep in Stock Quantities';
                        Image = SKU;
                        RunObject = Page "BET FN Keep In Stock Qty Lt";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Variant Code", "Location Code", "Starting Date");
                    }
                    action("Item Re&ferences")
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Item Re&ferences';
                        Visible = ItemReferenceVisible;
                        Image = Change;
                        RunObject = Page "Item Reference Entries";
                        RunPageLink = "Item No." = FIELD("No.");
                        ToolTip = 'Set up a customer''s or vendor''s own identification of the item. Item references to the customer''s item number means that the item number is automatically shown on sales documents instead of the number that you use.';
                    }
                    action("Substituti&ons")
                    {
                        ApplicationArea = All;
                        Caption = 'Substituti&ons';
                        ToolTip = 'View substitute items that are set up to be sold instead of the item.';
                        Image = ItemSubstitution;
                        RunObject = Page "Item Substitution Entry";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                    }
                    action("Nonstoc&k Items")
                    {
                        ApplicationArea = All;
                        Caption = 'Nonstoc&k Items';
                        ToolTip = 'View the list of items that you do not carry in inventory.';
                        Image = NonStockItem;
                        RunObject = Page "Catalog Item List";
                    }
                    action("&Bin Contents")
                    {
                        ApplicationArea = All;
                        Caption = '&Bin Contents';
                        ToolTip = 'View the bin content. A bin can hold several different items. Each item that has been fixed to the bin, placed in the bin, or for which the bin is the default bin appears in this window as a separate line. Some of the fields on the lines contain information about the bin for which you are creating bin content, for example, the bin ranking, and you cannot change these values.';
                        Image = BinContent;
                        RunObject = Page "Bin Content";
                        RunPageLink = "Item No." = FIELD("No.");
                    }
                    action(AdvancedTexts)
                    {
                        ApplicationArea = All;
                        Caption = 'Advanced Texts';
                        Tooltip = 'Advanced Texts';
                        Image = Text;

                        trigger OnAction()
                        var
                            AdvancedTextMgt_LC: Codeunit "BET FN Advanced Text Mgt";
                            RecordRef_LRR: RecordRef;
                        begin
                            // Fashion TB
                            RecordRef_LRR.GetTable(Rec);
                            AdvancedTextMgt_LC.EditAdvancedText(RecordRef_LRR, true);
                        end;
                    }
                }
                group(Montage)
                {
                    Caption = 'Assembly';
                    Image = AssemblyOrder;
                    action("Assembly Header")
                    {
                        ApplicationArea = Assembly;
                        Caption = 'Assembly Header';
                        ToolTip = 'Combine components in simple processes without the need of manufacturing functionality. Sell assembled items by building the item to order or by picking from stock.';
                        Image = AssemblyOrder;
                        RunObject = Page "Assembly Orders";
                        RunPageLink = "Item No." = FIELD("No.");
                    }
                    action("Assembly Lines")
                    {
                        ApplicationArea = All;
                        Caption = 'Assembly Lines';
                        Tooltip = 'Assembly Lines';
                        Image = AssemblyOrder;
                        RunObject = Page "Assembly Lines";
                        RunPageLink = "No." = FIELD("No."),
                                      Type = CONST(Item);
                        RunPageView = SORTING(Type, "No.");
                    }
                }
                action(Translations)
                {
                    ApplicationArea = All;
                    Caption = 'Translations';
                    ToolTip = 'View or edit translated item descriptions. Translated item descriptions are automatically inserted on documents according to the language code.';
                    Image = Translations;
                    RunObject = Page "Item Translations";
                    RunPageLink = "Item No." = FIELD("No.");
                }
                action(Identifiers)
                {
                    ApplicationArea = All;
                    Caption = 'Identifiers';
                    ToolTip = 'View a unique identifier for each item that you want warehouse employees to keep track of within the warehouse when using handheld devices. The item identifier can include the item number, the variant code and the unit of measure.';
                    Image = BarCode;
                    RunObject = Page "Item Identifiers";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.", "Variant Code", "Unit of Measure Code");
                }
            }
            group("Assembly/Production")
            {
                Caption = 'Assembly/Production';
                Image = Production;
                action(Structure)
                {
                    ApplicationArea = All;
                    Caption = 'Structure';
                    ToolTip = 'View the BOM structure.';
                    Image = Hierarchy;

                    trigger OnAction()
                    var
                        BOMStructure: Page "BOM Structure";
                    begin
                        BOMStructure.InitItem(Rec);
                        BOMStructure.Run();
                    end;
                }
                action("Cost Shares")
                {
                    ApplicationArea = All;
                    Caption = 'Cost Shares';
                    ToolTip = 'View how the costs of underlying items in the BOM roll up to the parent item. The information is organized according to the BOM structure to reflect at which levels the individual costs apply. Each item level can be collapsed or expanded to obtain an overview or detailed view.';
                    Image = CostBudget;

                    trigger OnAction()
                    var
                        BOMCostShares: Page "BOM Cost Shares";
                    begin
                        BOMCostShares.InitItem(Rec);
                        BOMCostShares.Run();
                    end;
                }
                group("Assemb&ly")
                {
                    Caption = 'Assemb&ly';
                    Image = AssemblyBOM;
                    action(AssemblyBOM)
                    {
                        ApplicationArea = All;
                        Caption = 'Assembly BOM';
                        ToolTip = 'View or edit the bill of material that specifies which items and resources are required to assemble the assembly item.';
                        Image = BOM;
                        RunObject = Page "Assembly BOM";
                        RunPageLink = "Parent Item No." = FIELD("No.");
                    }
                    action("Where-Used")
                    {
                        ApplicationArea = All;
                        Caption = 'Where-Used';
                        Tooltip = 'View a list of production BOMs in which the item is used.';
                        Image = Track;
                        RunObject = Page "Where-Used List";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                        RunPageView = SORTING(Type, "No.");
                    }
                    action("Calc. Stan&dard Cost")
                    {
                        ApplicationArea = All;
                        Caption = 'Calc. Stan&dard Cost';
                        Tooltip = 'Calc. Standard Cost';
                        Image = CalculateCost;

                        trigger OnAction()
                        begin
                            Clear(CalculateStandardCost_GC);
                            CalculateStandardCost_GC.CalcItem(Rec."No.", true);
                        end;
                    }
                    action("Calc. Unit Price")
                    {
                        ApplicationArea = All;
                        Caption = 'Calc. Unit Price';
                        Tooltip = 'Calc. Unit Price';
                        Image = SuggestItemPrice;

                        trigger OnAction()
                        begin
                            Clear(CalculateStandardCost_GC);
                            CalculateStandardCost_GC.CalcAssemblyItemPrice(Rec."No.")
                        end;
                    }
                }
                group(Production)
                {
                    Caption = 'Production';
                    Image = Production;
                    action("Production BOM")
                    {
                        ApplicationArea = All;
                        Caption = 'Production BOM';
                        ToolTip = 'Open the item''s production bill of material to view or edit its components.';
                        Image = BOM;
                        RunObject = Page "Production BOM";
                        RunPageLink = "No." = FIELD("Production BOM No.");
                    }
                    action(Action1117300014)
                    {
                        ApplicationArea = Manufacturing;
                        Caption = 'Where-Used';
                        Tooltip = 'View a list of production BOMs in which the item is used.';
                        Image = "Where-Used";

                        trigger OnAction()
                        var
                            ProdBOMWhereUsed: Page "Prod. BOM Where-Used";
                        begin
                            ProdBOMWhereUsed.SetItem(Rec, WorkDate());
                            ProdBOMWhereUsed.RunModal();
                        end;
                    }
                    action(Action1117300012)
                    {
                        ApplicationArea = All;
                        Caption = 'Calc. Stan&dard Cost';
                        Tooltip = 'Calc. Standard Cost';
                        Image = CalculateCost;

                        trigger OnAction()
                        begin
                            Clear(CalculateStandardCost_GC);
                            CalculateStandardCost_GC.CalcItem(Rec."No.", false);
                        end;
                    }
                }
            }
            group("S&ales")
            {
                Caption = 'S&ales';
                Image = Sales;
                action(Prices)
                {
                    ApplicationArea = All;
                    Caption = 'Prices';
                    Tooltip = 'Prices';
                    Image = SalesPrices;
                    Visible = not ExtendedPriceEnabled;
                    RunObject = Page "Sales Prices";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.");
                }
                action(SalesPriceLists)
                {
                    AccessByPermission = TableData "Sales Price Access" = R;
                    ApplicationArea = Basic, Suite;
                    Caption = 'Sales Prices';
                    Image = Price;
                    Promoted = true;
                    PromotedCategory = Category6;
                    Visible = ExtendedPriceEnabled;
                    ToolTip = 'Set up sales prices for the item. An item price is automatically granted on invoice lines when the specified criteria are met, such as customer, quantity, or ending date.';

                    trigger OnAction()
                    var
                        AmountType: Enum "Price Amount Type";
                        PriceType: Enum "Price Type";
                    begin
                        Rec.ShowPriceListLines(PriceType::Sale, AmountType::Price);
                        UpdateSpecialPriceListsTxt(PriceType::Sale);
                    end;
                }
                action(SalesPriceListsDiscounts)
                {
                    AccessByPermission = TableData "Sales Discount Access" = R;
                    ApplicationArea = Basic, Suite;
                    Caption = 'Sales Discounts';
                    Image = LineDiscount;
                    Promoted = true;
                    PromotedCategory = Category6;
                    Visible = ExtendedPriceEnabled;
                    ToolTip = 'Set up sales discounts for the item. An item discount is automatically granted on invoice lines when the specified criteria are met, such as customer, quantity, or ending date.';

                    trigger OnAction()
                    var
                        AmountType: Enum "Price Amount Type";
                        PriceType: Enum "Price Type";
                    begin
                        Rec.ShowPriceListLines(PriceType::Sale, AmountType::Discount);
                        UpdateSpecialPriceListsTxt(PriceType::Sale);
                    end;
                }
                action("Line Discounts")
                {
                    ApplicationArea = All;
                    Caption = 'Line Discounts';
                    Tooltip = 'Line Discounts';
                    Image = LineDiscount;
                    Visible = not ExtendedPriceEnabled;
                    RunObject = Page "Sales Line Discounts";
                    RunPageLink = Type = CONST(Item),
                                  Code = FIELD("No.");
                    RunPageView = SORTING(Type, Code);
                }
                action("Prepa&yment Percentages")
                {
                    ApplicationArea = All;
                    Caption = 'Prepa&yment Percentages';
                    Tooltip = 'View or edit the percentages of the price that can be paid as a prepayment.';
                    Image = PrepaymentPercentages;
                    RunObject = Page "Sales Prepayment Percentages";
                    RunPageLink = "Item No." = FIELD("No.");
                }
                action("Sales Bonus")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Bonus';
                    Tooltip = 'Sales Bonus';
                    Image = TeamSales;
                    RunObject = Page "BET FN Sales Bonus Item";
                    RunPageLink = Type = CONST(Item),
                                  Code = FIELD("No.");
                    RunPageView = SORTING(Type, Code)
                                  WHERE(Type = CONST(Item));
                }
                group(Documents)
                {
                    Caption = 'Documents';
                    Image = Documents;
                    action(Orders)
                    {
                        ApplicationArea = All;
                        Caption = 'Sales Orders';
                        Tooltip = 'View a list of ongoing orders for the item.';
                        Image = "Order";
                        RunObject = Page "Sales Orders";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                        RunPageView = SORTING("Document Type", Type, "No.");
                    }
                    action("Return Orders")
                    {
                        ApplicationArea = All;
                        Caption = 'Return Orders';
                        ToolTip = 'Open the list of ongoing return orders.';
                        Image = ReturnOrder;
                        RunObject = Page "Sales Return Orders";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                        RunPageView = SORTING("Document Type", Type, "No.");
                    }
                    separator(Action1117300108)
                    {
                    }
                    action("Whs. Shipments")
                    {
                        ApplicationArea = All;
                        Caption = 'Warehouse Shipments';
                        ToolTip = 'View the list of ongoing warehouse shipments.';
                        Image = ShipmentLines;
                        RunObject = Page "Whse. Shipment Lines";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", "Location Code", "Variant Code", "Due Date");
                    }
                }
                group("Posted Documents")
                {
                    Caption = 'Posted Documents';
                    Image = PostBatch;
                    action("Posted Whs. Shipments")
                    {
                        ApplicationArea = All;
                        Caption = 'Posted Whse Shipments';
                        Tooltip = 'Open the list of posted warehouse shipments.';
                        Image = PostedShipment;
                        Promoted = false;
                        RunObject = Page "Posted Whse. Shipment Lines";
                        RunPageLink = "Item No." = FIELD("No.");
                    }
                    action("Sales Shipments")
                    {
                        ApplicationArea = All;
                        Caption = 'Posted Sales Shipments';
                        Tooltip = 'Open the list of posted sales shipments.';
                        Image = PostedShipment;
                        RunObject = Page "Posted Sales Shipment Lines";
                        RunPageLink = "No." = FIELD("No.");
                    }
                    action("Posted Invoices")
                    {
                        ApplicationArea = All;
                        Caption = 'Posted Sales Invoices';
                        Tooltip = 'Open the list of posted sales invoices.';
                        Image = PostedTaxInvoice;
                        Promoted = false;
                        RunObject = Page "Posted Sales Invoice Lines";
                        RunPageLink = "No." = FIELD("No.");
                    }
                    action("Posted Credit Memos")
                    {
                        ApplicationArea = All;
                        Caption = 'Posted Sales Credit Memos';
                        Tooltip = 'Open the list of posted sales credit memos.';
                        Image = PostedCreditMemo;
                        RunObject = Page "Posted Sales Credit Memo Lines";
                        RunPageLink = "No." = FIELD("No.");
                    }
                }
            }
            group("&Purchases")
            {
                Caption = '&Purchases';
                Image = Purchasing;
                action("Ven&dors")
                {
                    ApplicationArea = All;
                    Caption = 'Vendors';
                    Tooltip = 'Vendors';
                    Image = Vendor;
                    RunObject = Page "Item Vendor Catalog";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.");
                }
                action(Action1117300091)
                {
                    ApplicationArea = All;
                    Caption = 'Prices';
                    Tooltip = 'Prices';
                    Image = ResourcePrice;
                    Visible = not ExtendedPriceEnabled;
                    RunObject = Page "Purchase Prices";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.");
                }
                action(Action1117300090)
                {
                    ApplicationArea = All;
                    Caption = 'Line Discounts';
                    Tooltip = 'Line Discounts';
                    Image = LineDiscount;
                    Visible = not ExtendedPriceEnabled;
                    RunObject = Page "Purchase Line Discounts";
                    RunPageLink = "Item No." = FIELD("No.");
                }
                action(PurchPriceLists)
                {
                    AccessByPermission = TableData "Purchase Price Access" = R;
                    ApplicationArea = Suite;
                    Caption = 'Purchase Prices';
                    Image = Price;
                    Visible = ExtendedPriceEnabled;
                    Promoted = true;
                    ToolTip = 'Set up purchase prices for the item. An item price is automatically granted on invoice lines when the specified criteria are met, such as vendor, quantity, or ending date.';
                    trigger OnAction()
                    var
                        AmountType: Enum "Price Amount Type";
                        PriceType: Enum "Price Type";
                    begin
                        Rec.ShowPriceListLines(PriceType::Purchase, AmountType::Price);
                        UpdateSpecialPriceListsTxt(PriceType::Purchase);
                    end;
                }
                action(PurchPriceListsDiscounts)
                {
                    AccessByPermission = TableData "Purchase Discount Access" = R;
                    ApplicationArea = Suite;
                    Caption = 'Purchase Discounts';
                    Image = LineDiscount;
                    Visible = ExtendedPriceEnabled;
                    Promoted = true;
                    ToolTip = 'Set up purchase discounts for the item. An item discount is automatically granted on invoice lines when the specified criteria are met, such as vendor, quantity, or ending date.';
                    trigger OnAction()
                    var
                        AmountType: Enum "Price Amount Type";
                        PriceType: Enum "Price Type";
                    begin
                        Rec.ShowPriceListLines(PriceType::Purchase, AmountType::Discount);
                        UpdateSpecialPriceListsTxt(PriceType::Purchase);
                    end;
                }
                action(Action1117300089)
                {
                    ApplicationArea = All;
                    Caption = 'Prepayment Percentages';
                    Tooltip = 'Prepayment Percentages';
                    Image = PrepaymentPercentages;
                    RunObject = Page "Purchase Prepmt. Percentages";
                    RunPageLink = "Item No." = FIELD("No.");
                }
                action("Pla&nned Delivery Dates")
                {
                    ApplicationArea = All;
                    Caption = 'Planned Delivery Dates';
                    Tooltip = 'Planned Delivery Dates';
                    Image = CalendarWorkcenter;

                    trigger OnAction()
                    var
                        FashionSetup_LT: Record "BET FN Fashion Setup";
                        ProdPlan_LT: Record "BET FN Product Planning";
                        NoProductPlanDefinedErr: Label 'No Product Plan defined for Season %1.', Comment = '%1';
                    begin
                        FashionSetup_LT.Get();
                        FashionSetup_LT.TestField(FashionSetup_LT."Current Purchase Season");
                        if not ProdPlan_LT.PlanExistsForItem(Rec, ProdPlan_LT) then
                            Error(NoProductPlanDefinedErr, FashionSetup_LT."Current Purchase Season")
                        else
                            Page.RunModal(0, ProdPlan_LT);
                    end;
                }
                group(Action1117300083)
                {
                    Caption = 'Documents';
                    Image = Documents;
                    action(Action1117300082)
                    {
                        ApplicationArea = All;
                        Caption = 'Purchase Orders';
                        Tooltip = 'Purchase Orders';
                        Image = Document;
                        RunObject = Page "Purchase Orders";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                        RunPageView = SORTING("Document Type", Type, "No.");
                    }
                    action(Action1117300081)
                    {
                        ApplicationArea = All;
                        Caption = 'Return Orders';
                        ToolTip = 'Open the list of ongoing return orders.';
                        Image = ReturnOrder;
                        RunObject = Page "Purchase Return Orders";
                        RunPageLink = Type = CONST(Item),
                                      "No." = FIELD("No.");
                        RunPageView = SORTING("Document Type", Type, "No.");
                    }
                    action(Advices)
                    {
                        ApplicationArea = All;
                        Caption = 'Advices';
                        Tooltip = 'Advices';
                        Image = ViewDocumentLine;
                        RunObject = Page "BET FN Advice Lines";
                        RunPageLink = "Item No." = FIELD("No.");
                        RunPageView = SORTING("Item No.", Colour, "Size Run", "Expected Receipt Date", "Location Code", Size);
                    }
                    action("Quality Check Documents")
                    {
                        ApplicationArea = All;
                        Caption = 'Quality Checks';
                        Tooltip = 'Quality Checks';
                        Image = Documents;
                        RunObject = Page "BET FN Quality Checksum";
                        RunPageLink = "Item No." = FIELD("No.");
                    }
                }
                group(Action1117300073)
                {
                    Caption = 'Posted Documents';
                    Image = PostBatch;
                    action("Purchase Receipts")
                    {
                        ApplicationArea = All;
                        Caption = 'Purchase Receipts';
                        Tooltip = 'Purchase Receipts';
                        Image = ShipmentLines;
                        RunObject = Page "Posted Purchase Receipt Lines";
                        RunPageLink = "No." = FIELD("No.");
                    }
                    action(Action1117300071)
                    {
                        ApplicationArea = All;
                        Caption = 'Posted Invoices';
                        Tooltip = 'Posted Invoices';
                        Image = PostedVendorBill;
                        RunObject = Page "Posted Purchase Invoice Lines";
                        RunPageLink = "No." = FIELD("No.");
                        RunPageView = SORTING(Type, "No.", "Variant Code");
                    }
                    action(Action1117300070)
                    {
                        ApplicationArea = All;
                        Caption = 'Posted Credit Memos';
                        Tooltip = 'Posted Credit Memos';
                        Image = PostedCreditMemo;
                        RunObject = Page "Posted Purchase Cr. Memo Lines";
                        RunPageLink = "No." = FIELD("No.");
                    }
                    action("Posted Advices")
                    {
                        ApplicationArea = All;
                        Caption = 'Posted Advices';
                        Tooltip = 'Posted Advices';
                        Image = ViewDocumentLine;
                        RunObject = Page "BET FN Posted Advice Lines";
                        RunPageLink = "Item No." = FIELD("No.");
                    }
                }
            }
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                Image = "Action";
                action(CopyItem)
                {
                    AccessByPermission = TableData Item = I;
                    ApplicationArea = Basic, Suite;
                    Caption = 'Copy Item';
                    Image = Copy;
                    ToolTip = 'Create a copy of the current item.';

                    trigger OnAction()
                    begin
                        Codeunit.Run(Codeunit::"Copy Item", Rec);
                    end;
                }
                separator(Action1140088)
                {
                }
                action("Create &Variants")
                {
                    ApplicationArea = All;
                    Caption = 'Create Item Variants';
                    Tooltip = 'Create Item Variants';
                    Image = New;
                    Promoted = true;

                    trigger OnAction()
                    var
                        ItemVar_LT: Record "Item Variant";
                        CreateVariantsView_LP: Page "BET FN Create Variants View";
                    begin
                        if Rec."BET FN Identification Nos Type" = Rec."BET FN Identification Nos Type"::Default then begin
                            ItemVar_LT.Reset();
                            ItemVar_LT.SetRange(ItemVar_LT."Item No.", Rec."No.");
                            ItemVar_LT.FilterGroup(2);
                            Page.RunModal(Page::"Item Variants", ItemVar_LT);
                        end else begin
                            Clear(CreateVariantsView_LP);
                            CreateVariantsView_LP.DefItem(Rec."No.");
                            CreateVariantsView_LP.RunModal();
                        end;
                    end;
                }
                action("Create &EAN Numbers")
                {
                    ApplicationArea = All;
                    Caption = 'Create EAN-Code';
                    Tooltip = 'Create EAN-Code';
                    Image = New;
                    Promoted = true;

                    trigger OnAction()
                    var
                        ItemFunctions_LC: Codeunit "BET FN Item Functions";
                        CreateEanCardQst: Label 'Create EAN-Code now?';
                    begin
                        if not Confirm(CreateEanCardQst, false) then
                            exit;
                        ItemFunctions_LC.CreateEANCards_FN(Rec);
                    end;
                }
                action("Create &Lots")
                {
                    ApplicationArea = All;
                    Caption = 'Create Lots';
                    Tooltip = 'Create Lots';
                    Image = NewLotProperties;
                    Promoted = true;

                    trigger OnAction()
                    var
                        LotMgt_LC: Codeunit "BET FN Lot Mgt";
                    begin
                        // BEDAV USC 24.05.16...
                        LotMgt_LC.CreateLot(Rec);
                        // ...BEDAV USC 24.05.16
                    end;
                }
                action(CalcNew)
                {
                    ApplicationArea = All;
                    Caption = 'Create Calculation';
                    Tooltip = 'Create Calculation';
                    Image = NewDocument;
                    Promoted = true;
                    Visible = CalcNewVisible_G;

                    RunObject = Page "BET FN Calculation";
                    RunPageLink = Season = Field("BET FN Season"),
                                        "Item No." = Field("No.");
                    RunPageMode = Create;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        ItemCostMgt_GC.CalculateAverageCost(Rec, AverageCostLCY_G, AverageCostACY_G);
        EnablePlanningControls();

        ShowDim();
        SetActionsVisible(Rec);
    end;

    trigger OnInit()
    begin
        IncludeInventoryEnable := true;
        OrderMultipleEnable := true;
        MaximumOrderQtyEnable := true;
        MinimumOrderQtyEnable := true;
        MaximumInventoryEnable := true;
        ReorderQtyEnable := true;
        ReorderPointEnable := true;
        SafetyStockQtyEnable := true;
        SafetyLeadTimeEnable := true;
        FDim10Editable := true;
        FDim9Editable := true;
        FDim8Editable := true;
        FDim7Editable := true;
        FDim6Editable := true;
        FDim5Editable := true;
        FDim4Editable := true;
        FDim3Editable := true;
        FDim2Editable := true;
        FDim1Editable := true;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        Rec."BET FN Ingredient" := false;
        Rec."BET FN Item Type" := Rec."BET FN Item Type"::Production;
    end;

    var
        CalculateStandardCost_GC: Codeunit "Calculate Standard Cost";
        ItemAvailabilityFormsMgt_GC: Codeunit "Item Availability Forms Mgt";
        ItemCostMgt_GC: Codeunit ItemCostManagement;
        PriceCalculationMgt: Codeunit "Price Calculation Mgt.";
        [InDataSet]
        AdmScaleDesignNewVisible_G: Boolean;
        [InDataSet]
        AdmScaleDesignVisible_G: Boolean;
        [InDataSet]
        AdmScaleMonitoringNewVisible_G: Boolean;
        [InDataSet]
        AdmScaleMonitoringVisible_G: Boolean;
        [InDataSet]
        BOMNewVisible_G: Boolean;
        [InDataSet]
        BOMVisible_G: Boolean;
        [InDataSet]
        CalcNewVisible_G: Boolean;
        [InDataSet]
        CalcVisible_G: Boolean;
        [InDataSet]
        ColourMatrixNewVisible_G: Boolean;
        [InDataSet]
        ColourMatrixVisible_G: Boolean;
        [InDataSet]
        ColourPosNewVisible_G: Boolean;
        [InDataSet]
        ColourPosVisible_G: Boolean;
        [InDataSet]
        DampenerPeriodEnable: Boolean;
        [InDataSet]
        DampenerQtyEnable: Boolean;
        [InDataSet]
        ExtDocsNewVisible_G: Boolean;
        [InDataSet]
        ExtDocsVisible_G: Boolean;
        [InDataSet]
        FDim1Editable: Boolean;
        [InDataSet]
        FDim2Editable: Boolean;
        [InDataSet]
        FDim3Editable: Boolean;
        [InDataSet]
        FDim4Editable: Boolean;
        [InDataSet]
        FDim5Editable: Boolean;
        [InDataSet]
        FDim6Editable: Boolean;
        [InDataSet]
        FDim7Editable: Boolean;
        [InDataSet]
        FDim8Editable: Boolean;
        [InDataSet]
        FDim9Editable: Boolean;
        [InDataSet]
        FDim10Editable: Boolean;
        [InDataSet]
        IncludeInventoryEnable: Boolean;
        [InDataSet]
        ItemReferenceVisible: Boolean;
        [InDataSet]
        LotAccumulationPeriodEnable: Boolean;
        [InDataSet]
        MaterialNewVisible_G: Boolean;
        [InDataSet]
        MaterialVisible_G: Boolean;
        [InDataSet]
        MaximumInventoryEnable: Boolean;
        [InDataSet]
        MaximumOrderQtyEnable: Boolean;
        [InDataSet]
        MinimumOrderQtyEnable: Boolean;
        [InDataSet]
        OrderMultipleEnable: Boolean;
        [InDataSet]
        OverflowLevelEnable: Boolean;
        [InDataSet]
        ProcessChainNewVisible_G: Boolean;
        [InDataSet]
        ProcessChainVisible_G: Boolean;
        [InDataSet]
        PropertiesNewVisible_G: Boolean;
        [InDataSet]
        PropertiesVisible_G: Boolean;
        [InDataSet]
        ReorderPointEnable: Boolean;
        [InDataSet]
        ReorderQtyEnable: Boolean;
        [InDataSet]
        ReschedulingPeriodEnable: Boolean;
        [InDataSet]
        RoutingNewVisible_G: Boolean;
        [InDataSet]
        RoutingVisible_G: Boolean;
        [InDataSet]
        SafetyLeadTimeEnable: Boolean;
        [InDataSet]
        SafetyStockQtyEnable: Boolean;
        [InDataSet]
        TimeBucketEnable: Boolean;
        AverageCostACY_G: Decimal;
        AverageCostLCY_G: Decimal;
        DimCaption_G: array[10] of Text[30];
        ExtendedPriceEnabled: Boolean;
        CreateNewTxt: Label 'Create New...';
        ViewExistingTxt: Label 'View Existing Prices and Discounts...';
        PurchPriceListsText: Text;
        SalesPriceListsText: Text;

    trigger OnOpenPage()
    var
        ItemReferenceMgt: Codeunit "Item Reference Management";
    begin
        ItemReferenceVisible := ItemReferenceMgt.IsEnabled();

        // [price-calculation]
        ExtendedPriceEnabled := PriceCalculationMgt.IsExtendedPriceCalculationEnabled();
    end;

    procedure EnablePlanningControls()
    var
        PlanningGetParam: Codeunit "Planning-Get Parameters";
        TimeBucketEnabled: Boolean;
        SafetyLeadTimeEnabled: Boolean;
        SafetyStockQtyEnabled: Boolean;
        ReorderPointEnabled: Boolean;
        ReorderQtyEnabled: Boolean;
        MaximumInventoryEnabled: Boolean;
        MinimumOrderQtyEnabled: Boolean;
        MaximumOrderQtyEnabled: Boolean;
        OrderMultipleEnabled: Boolean;
        IncludeInventoryEnabled: Boolean;
        ReschedulingPeriodEnabled: Boolean;
        LotAccumulationPeriodEnabled: Boolean;
        DampenerPeriodEnabled: Boolean;
        DampenerQtyEnabled: Boolean;
        OverflowLevelEnabled: Boolean;
    begin
        PlanningGetParam.SetUpPlanningControls(Rec."Reordering Policy".AsInteger(), Rec."Include Inventory",
          TimeBucketEnabled, SafetyLeadTimeEnabled, SafetyStockQtyEnabled,
          ReorderPointEnabled, ReorderQtyEnabled, MaximumInventoryEnabled,
          MinimumOrderQtyEnabled, MaximumOrderQtyEnabled, OrderMultipleEnabled, IncludeInventoryEnabled,
          ReschedulingPeriodEnabled, LotAccumulationPeriodEnabled,
          DampenerPeriodEnabled, DampenerQtyEnabled, OverflowLevelEnabled);

        TimeBucketEnable := TimeBucketEnabled;
        SafetyLeadTimeEnable := SafetyLeadTimeEnabled;
        SafetyStockQtyEnable := SafetyStockQtyEnabled;
        ReorderPointEnable := ReorderPointEnabled;
        ReorderQtyEnable := ReorderQtyEnabled;
        MaximumInventoryEnable := MaximumInventoryEnabled;
        MinimumOrderQtyEnable := MinimumOrderQtyEnabled;
        MaximumOrderQtyEnable := MaximumOrderQtyEnabled;
        OrderMultipleEnable := OrderMultipleEnabled;
        IncludeInventoryEnable := IncludeInventoryEnabled;
        ReschedulingPeriodEnable := ReschedulingPeriodEnabled;
        LotAccumulationPeriodEnable := LotAccumulationPeriodEnabled;
        DampenerPeriodEnable := DampenerPeriodEnabled;
        DampenerQtyEnable := DampenerQtyEnabled;
        OverflowLevelEnable := OverflowLevelEnabled;
    end;

    procedure ShowDim()
    var
        FashionDefDim_LT: Record "BET FN Fashion Default Dim";
        DimEdit_L: array[10] of Boolean;
    begin
        FashionDefDim_LT.FashDimCaptions(DimCaption_G); //BEDAV FD 31.01.17 über CaptionClass des Tabellenfelds
        FashionDefDim_LT.FashDimNeedInput(Database::"Item Category", Rec."Item Category Code", DimEdit_L);

        FDim1Editable := DimEdit_L[1];
        FDim2Editable := DimEdit_L[2];
        FDim3Editable := DimEdit_L[3];
        FDim4Editable := DimEdit_L[4];
        FDim5Editable := DimEdit_L[5];
        FDim6Editable := DimEdit_L[6];
        FDim7Editable := DimEdit_L[7];
        FDim8Editable := DimEdit_L[8];
        FDim9Editable := DimEdit_L[9];
        FDim10Editable := DimEdit_L[10];
    end;

    procedure SetActionsVisible(Item_PT: Record Item)
    var
        ProcessChainHeader_LT: Record "BET FN Process Chain Header";
        ModelProperty_LT: Record "BET FN Model Property";
        ColourPosition_LT: Record "BET FN Colour Position";
        ColourPositionMatrix_LT: Record "BET FN Colour Position Matrix";
        AdmeasurementScale_LT: Record "BET FN Admeasurement Scale";
        AdmeasProdDevelopm_LT: Record "BET FN Admeas Prod Dvlpmt";
        CalcHead_LT: Record "BET FN Calculation Header";
        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
        RecRef_LRR: RecordRef;
    begin
        // [fashion-documents]..
        RecRef_LRR.GetTable(Rec);
        if FashionDocumentMgt_LC.CheckHasDocument(RecRef_LRR) then begin
            ExtDocsNewVisible_G := false;
            ExtDocsVisible_G := true;
        end else begin
            ExtDocsNewVisible_G := true;
            ExtDocsVisible_G := false;
        end;
        // ..[fashion-documents]

        // Lieferkette/Prozesskette
        ProcessChainHeader_LT.Reset();
        ProcessChainHeader_LT.SetCurrentKey("Item No.");
        ProcessChainHeader_LT.SetRange("Item No.", Rec."No.");
        if ProcessChainHeader_LT.IsEmpty() then begin
            ProcessChainNewVisible_G := true;
            ProcessChainVisible_G := false;
        end else begin
            ProcessChainNewVisible_G := false;
            ProcessChainVisible_G := true;
        end;

        // Eigenschaften
        ModelProperty_LT.Reset();
        ModelProperty_LT.SetCurrentKey("Item No.", "Line No.");
        ModelProperty_LT.SetRange("Item No.", Item_PT."No.");
        if ModelProperty_LT.IsEmpty() then begin
            PropertiesNewVisible_G := true;
            PropertiesVisible_G := false;
        end else begin
            PropertiesNewVisible_G := false;
            PropertiesVisible_G := true;
        end;

        // Material
        if Item_PT."BET FN Main Material" = '' then begin
            MaterialNewVisible_G := true;
            MaterialVisible_G := false;
        end else begin
            MaterialNewVisible_G := false;
            MaterialVisible_G := true;
        end;

        // Farbpositionen
        ColourPosition_LT.Reset();
        ColourPosition_LT.SetCurrentKey("Item No.", "Colour Position");
        ColourPosition_LT.SetRange("Item No.", Item_PT."No.");
        if ColourPosition_LT.IsEmpty() then begin
            ColourPosNewVisible_G := true;
            ColourPosVisible_G := false;
        end else begin
            ColourPosNewVisible_G := false;
            ColourPosVisible_G := true;
        end;

        // Farbmatrix
        ColourPositionMatrix_LT.Reset();
        ColourPositionMatrix_LT.SetCurrentKey("Item No.", Colour, "Line No.");
        ColourPositionMatrix_LT.SetRange("Item No.", Item_PT."No.");
        if ColourPositionMatrix_LT.IsEmpty() then begin
            ColourMatrixNewVisible_G := true;
            ColourMatrixVisible_G := false;
        end else begin
            ColourMatrixNewVisible_G := false;
            ColourMatrixVisible_G := true;
        end;

        // Entwurf Maßtabelle
        AdmeasurementScale_LT.Reset();
        AdmeasurementScale_LT.SetRange("Item No.", Item_PT."No.");
        if AdmeasurementScale_LT.IsEmpty() then begin
            AdmScaleDesignNewVisible_G := true;
            AdmScaleDesignVisible_G := false;
        end else begin
            AdmScaleDesignNewVisible_G := false;
            AdmScaleDesignVisible_G := true;
        end;

        // Produktüberwachung Maßtabelle
        AdmeasProdDevelopm_LT.Reset();
        AdmeasProdDevelopm_LT.SetRange("Item No.", Item_PT."No.");
        if AdmeasProdDevelopm_LT.IsEmpty() then begin
            AdmScaleMonitoringNewVisible_G := true;
            AdmScaleMonitoringVisible_G := false;
        end else begin
            AdmScaleMonitoringNewVisible_G := false;
            AdmScaleMonitoringVisible_G := true;
        end;

        // Kalkulation
        CalcHead_LT.Reset();
        CalcHead_LT.SetRange("Item No.", Item_PT."No.");
        if CalcHead_LT.IsEmpty() then begin
            CalcNewVisible_G := true;
            CalcVisible_G := false;
        end else begin
            CalcNewVisible_G := false;
            CalcVisible_G := true;
        end;

        // Arbeitsplan
        if Item_PT."Routing No." = '' then begin
            RoutingNewVisible_G := true;
            RoutingVisible_G := false;
        end else begin
            RoutingNewVisible_G := false;
            RoutingVisible_G := true;
        end;

        // Stückliste
        if Item_PT."Production BOM No." = '' then begin
            BOMNewVisible_G := true;
            BOMVisible_G := false;
        end else begin
            BOMNewVisible_G := false;
            BOMVisible_G := true;
        end;
    end;

    local procedure UpdateSpecialPriceListsTxt(PriceType: Enum "Price Type")
    begin
        if PriceType in [PriceType::Any, PriceType::Sale] then
            SalesPriceListsText := GetPriceActionText(PriceType::Sale);
        if PriceType in [PriceType::Any, PriceType::Purchase] then
            PurchPriceListsText := GetPriceActionText(PriceType::Purchase);
    end;

    local procedure GetPriceActionText(PriceType: Enum "Price Type"): Text
    var
        PriceListLine: Record "Price List Line";
        PriceAssetList: Codeunit "Price Asset List";
        PriceUXManagement: Codeunit "Price UX Management";
        AssetType: Enum "Price Asset Type";
        AmountType: Enum "Price Amount Type";
    begin
        PriceAssetList.Add(AssetType::Item, Rec."No.");
        PriceUXManagement.SetPriceListLineFilters(PriceListLine, PriceAssetList, PriceType, AmountType::Any);
        if PriceListLine.IsEmpty then
            exit(CreateNewTxt);
        exit(ViewExistingTxt);
    end;
}

