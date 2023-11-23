/// <summary>
/// This page shows detailed information about a fashion model.
/// 
/// Modules: [fn-core]
/// </summary>
page 5138671 "BET FN Model Card"
{
    UsageCategory = None;
    Caption = 'Model Card';
    DataCaptionFields = "No.", Description;
    PageType = Card;
    RefreshOnActivate = true;
    SourceTable = Item;

    layout
    {
        area(Content)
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
                        ToolTip = 'Specifies the No.';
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
                        ToolTip = 'Specifies the No. 2.';
                    }
                    field(Description; Rec.Description)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Description.';
                        ColumnSpan = 2;
                        Importance = Promoted;
                    }
                    field("Description 2"; Rec."Description 2")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Description 2.';
                        ColumnSpan = 2;
                    }
                    field("Item Type"; Rec."BET FN Item Type")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Item Type.';
                    }
                }
                group(Control5079245)
                {
                    ShowCaption = false;
                    field("Search Description"; Rec."Search Description")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Search Description.';
                        ColumnSpan = 2;
                        Importance = Promoted;
                    }
                }
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if model is blocked.';
                }
                field("Last Date Modified"; Rec."Last Date Modified")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the last modification date.';
                    Importance = Promoted;
                }
            }
            group(Waregroups)
            {
                Caption = 'Waregroups';
                Visible = DivisionVisible;
                group(Division)
                {
                    Caption = 'Division';
                    field(Control5079233; Rec."BET FN Division")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Division.';
                    }
                    field("Division Description"; Rec."BET FN Division Description")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Division Description.';
                        Importance = Promoted;
                    }
                }
                group("Main Waregroup")
                {
                    Caption = 'Main Waregroup';
                    Visible = MainWaregroupVisible;
                    field(Control5079230; Rec."BET FN Main Waregroup")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Main Waregroup.';
                    }
                    field("Main Waregroup Description"; Rec."BET FN Main Waregroup Desc")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Main Waregroup Description.';
                        Importance = Promoted;
                    }
                }
                group("Item Category")
                {
                    Caption = 'Item Category';
                    field("Item Category Code"; Rec."Item Category Code")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Item Category Code.';
                    }
                    field("Item Category Description"; Rec."BET FN Item Category Desc")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Item Category Description.';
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
                    ToolTip = 'Specifies the Season.';
                    Importance = Promoted;
                }
                field(Collection; Rec."BET FN Collection")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Collection.';
                }
                field("Collection Description"; Rec."BET FN Collection Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Collection Description.';
                    Importance = Promoted;
                }
                field("Main Material"; Rec."BET FN Main Material")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Main Material.';
                }
                field("Ident Numbers Type"; Rec."BET FN Identification Nos Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Ident Numbers Type.';
                }
                field("Target Group"; Rec."BET FN Target Group")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Target Group.';
                }
                field("Label Type"; Rec."BET FN Label Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Label Type.';
                }
                field("Price Level"; Rec."BET FN Price Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Price Level.';
                }
                field("BET FN Price Classification"; Rec."BET FN Price Classification")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Price Classification.';
                }
                field("BET FN Price Class. Text"; Rec."BET FN Price Class. Text")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Price Classification Description.';
                }
                field("Set Item"; Rec."BET FN Set Item")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the item is a set item.';
                }
                field(Ingredient; Rec."BET FN Ingredient")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the item is an ingredient.';
                }
                field("Model Status"; Rec."BET FN Model Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Model Status.';
                    Importance = Promoted;
                }
                group(Brand)
                {
                    Caption = 'Brand Code';
                    field(Control5079214; Rec."BET FN Brand")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Brand.';
                        ColumnSpan = 2;
                        Importance = Promoted;
                    }
                    field("Brand Description"; Rec."BET FN Brand Description")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Brand Description.';
                    }
                }
            }
            group(Invoicing)
            {
                Caption = 'Invoicing';
                field("Costing Method"; Rec."Costing Method")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Costing Method.';
                    Importance = Promoted;
                }
                field("Base Unit of Measure"; Rec."Base Unit of Measure")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Base Unit of Measure.';
                    Importance = Promoted;
                }
                field("Sales Unit of Measure"; Rec."Sales Unit of Measure")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Unit of Measure for Sales.';
                }
                field("Purch. Unit of Measure"; Rec."Purch. Unit of Measure")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Unit of Measure for Purchases.';
                }
            }
            group(Replenishment)
            {
                Caption = 'Replenishment';
                field("Replenishment System"; Rec."Replenishment System")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Replenishment System.';
                    Importance = Promoted;
                }
                field("Replenishment by"; Rec."BET FN Replenishment By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies how the item is Replenished.';
                }
                field("NOS Order Limit Quantity"; Rec."BET FN NOS Order Limit Qty")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the NOS Order Limit Quantity.';
                }
                field("NOS Pick Quantity"; Rec."BET FN NOS Pick Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the NOS Pick Quantity.';
                }
                field("Depository Item"; Rec."BET FN Depository Item")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the item is a Depository Item.';
                }
                group(Control5079262)
                {
                    Caption = 'Production';
                    field("Production BOM No."; Rec."Production BOM No.")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Production BOM No.';
                    }
                    field("Providing Unit of Measure"; Rec."BET FN Providing Unit Of Meas")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Providing Unit of Measure.';
                        Editable = Rec."BET FN Ingredient";
                    }
                }
                group(Vendor)
                {
                    Caption = 'Vendor';
                    field("Vendor No."; Rec."Vendor No.")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Vendor No.';
                        ColumnSpan = 1;
                    }
                    field("Vendor Name"; Rec."BET FN Vendor Name")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Vendor Name.';
                        Caption = 'Vendor Name';
                        ColumnSpan = 2;
                        Importance = Promoted;
                    }
                    field("Vendor Item No."; Rec."Vendor Item No.")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Vendor Item No.';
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
                    ToolTip = 'Specifies the Tariff No.';
                    Importance = Promoted;
                }
                field("Country/Region of Origin Code"; Rec."Country/Region of Origin Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Country/Region of Origin Code.';
                    Importance = Promoted;
                }
                field("Country/Region Purchased Code"; Rec."Country/Region Purchased Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Country/Region Purchased Code.';
                }
                field("Net Weight"; Rec."Net Weight")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Net Weight.';
                    Importance = Promoted;
                }
                field("Gross Weight"; Rec."Gross Weight")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Gross Weight.';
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
                        ToolTip = 'Specifies the Global Dimension 1 Code.';
                    }
                    field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Global Dimension 2 Code.';
                    }
                }
                group(Control1117300044)
                {
                    ShowCaption = false;
                    field(FDim1; Rec."BET FN FDim1")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Fashion Dimension 1.';
                        Editable = FDim1Editable;
                    }
                    field("FDim1 Description"; Rec."BET FN FDim1 Description")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Fashion Dimension 1 Description.';
                    }
                    field(FDim2; Rec."BET FN FDim2")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Fashion Dimension 2.';
                        Editable = FDim2Editable;
                    }
                    field("FDim2 Description"; Rec."BET FN FDim2 Description")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Fashion Dimension 2 Description.';
                    }
                    field(FDim3; Rec."BET FN FDim3")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Fashion Dimension 3.';
                        Editable = FDim3Editable;
                    }
                    field("FDim3 Description"; Rec."BET FN FDim3 Description")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Fashion Dimension 3 Description.';
                    }
                    field(FDim4; Rec."BET FN FDim4")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Fashion Dimension 4.';
                        Editable = FDim4Editable;
                    }
                    field("FDim4 Description"; Rec."BET FN FDim4 Description")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Fashion Dimension 4 Description.';
                    }
                    field(FDim5; Rec."BET FN FDim5")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Fashion Dimension 5.';
                        Editable = FDim5Editable;
                    }
                    field("FDim5 Description"; Rec."BET FN FDim5 Description")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Fashion Dimension 5 Description.';
                    }
                    field(FDim6; Rec."BET FN FDim6")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Fashion Dimension 6.';
                        Editable = FDim6Editable;
                    }
                    field("FDim6 Description"; Rec."BET FN FDim6 Description")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Fashion Dimension 6 Description.';
                    }
                    field(FDim7; Rec."BET FN FDim7")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Fashion Dimension 7.';
                        Editable = FDim7Editable;
                    }
                    field("FDim7 Description"; Rec."BET FN FDim7 Description")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Fashion Dimension 7 Description.';
                    }
                    field(FDim8; Rec."BET FN FDim8")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Fashion Dimension 8.';
                        Editable = FDim8Editable;
                    }
                    field("FDim8 Description"; Rec."BET FN FDim8 Description")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Fashion Dimension 8 Description.';
                    }
                    field(FDim9; Rec."BET FN FDim9")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Fashion Dimension 9.';
                        Editable = FDim9Editable;
                    }
                    field("FDim9 Description"; Rec."BET FN FDim9 Description")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Fashion Dimension 9 Description.';
                    }
                    field(FDim10; Rec."BET FN FDim10")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Fashion Dimension 10.';
                        Editable = FDim10Editable;
                    }
                    field("FDim10 Description"; Rec."BET FN FDim10 Description")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Fashion Dimension 10 Description.';
                    }
                }
            }
        }
        area(FactBoxes)
        {
            part(Control1117300138; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = field("No.");
                SubPageView = sorting("No.");
            }
            part(Control1901181707; "BET FN Model Variants FactB")
            {
                ApplicationArea = All;
                SubPageLink = "No." = field("No.");
                Visible = true;
            }
            part(Control1117300010; "BET FN Model Assgd Colrs FactB")
            {
                ApplicationArea = All;
                SubPageLink = "Item No." = field("No.");
            }
            part(Control1117300018; "BET FN Assgd Wshg Lbls FactB")
            {
                ApplicationArea = All;
                SubPageLink = "Item No." = field("No.");
            }
            part("Quality Checks"; "BET FN Quality Check Ovv FactB")
            {
                ApplicationArea = All;
                Caption = 'Quality Checks';
                SubPageLink = "Item No." = field("No.");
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
        area(Navigation)
        {
            group("&Model")
            {
                Caption = 'Model';
                action(BETFNExtDocsNew)
                {
                    ApplicationArea = All;
                    Caption = 'External Documents';
                    ToolTip = 'Open the list of attached external documents.';
                    Image = NewSparkle;
                    Visible = ExtDocsNewVisible;

                    trigger OnAction()
                    var
                        BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
                        RecRef: RecordRef;
                    begin
                        RecRef.GetTable(Rec);
                        BETFNFashionDocumentMgt.EditDocuments(RecRef);
                    end;
                }
                action(BETFNExtDocs)
                {
                    ApplicationArea = All;
                    Caption = 'External Documents';
                    ToolTip = 'Open the list of attached external documents.';
                    Image = Approve;
                    Visible = ExtDocsVisible;

                    trigger OnAction()
                    var
                        BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
                        RecRef: RecordRef;
                    begin
                        RecRef.GetTable(Rec);
                        BETFNFashionDocumentMgt.EditDocuments(RecRef);
                    end;
                }
                action(ProcessChainNew)
                {
                    ApplicationArea = All;
                    Caption = 'Process Chain';
                    ToolTip = 'Process Chain';
                    Image = NewSparkle;
                    Visible = ProcessChainNewVisible;

                    trigger OnAction()
                    var
                        BETFNProcessChainHeader: Record "BET FN Process Chain Header";
                    begin
                        BETFNProcessChainHeader.Reset();
                        BETFNProcessChainHeader.SetCurrentKey("Item No.");
                        BETFNProcessChainHeader.SetRange("Item No.", Rec."No.");
                        if not BETFNProcessChainHeader.FindFirst() then begin
                            BETFNProcessChainHeader.Init();
                            BETFNProcessChainHeader."No." := '';
                            BETFNProcessChainHeader."Item No." := Rec."No.";
                            BETFNProcessChainHeader.Insert(true);
                        end;
                        Commit();
                        Page.RunModal(Page::"BET FN Process Chain List", BETFNProcessChainHeader);
                    end;
                }
                action(ProcessChain)
                {
                    ApplicationArea = All;
                    Caption = 'Process Chain';
                    ToolTip = 'Process Chain';
                    Image = Approve;
                    RunObject = page "BET FN Process Chain List";
                    RunPageLink = "Item No." = field("No.");
                    RunPageView = sorting("Item No.");
                    Visible = ProcessChainVisible;
                }
                action(PropertiesNew)
                {
                    ApplicationArea = All;
                    Caption = 'Properties';
                    ToolTip = 'Properties';
                    Image = NewSparkle;
                    RunObject = page "BET FN Model Property";
                    RunPageLink = "Item No." = field("No.");
                    RunPageView = sorting("Item No.", "Line No.");
                    Visible = PropertiesNewVisible;
                }
                action(Properties)
                {
                    ApplicationArea = All;
                    Caption = 'Properties';
                    ToolTip = 'Properties';
                    Image = Approve;
                    RunObject = page "BET FN Model Property";
                    RunPageLink = "Item No." = field("No.");
                    RunPageView = sorting("Item No.", "Line No.");
                    Visible = PropertiesVisible;
                }
                action(MaterialNew)
                {
                    ApplicationArea = All;
                    Caption = 'Main Material';
                    ToolTip = 'Main Material';
                    Image = NewSparkle;
                    Visible = MaterialNewVisible;

                    trigger OnAction()
                    begin
                        Rec.TestField("BET FN Main Material");
                    end;
                }
                action(Material)
                {
                    ApplicationArea = All;
                    Caption = 'Main Material';
                    ToolTip = 'Main Material';
                    Image = Approve;
                    RunObject = page "BET FN Material Card";
                    RunPageLink = Code = field("BET FN Main Material");
                    Visible = MaterialVisible;
                }
                group("Colour Matri&x")
                {
                    Caption = 'Colour Matrix';
                    Image = Category;
                    action(ColourPosNew)
                    {
                        ApplicationArea = All;
                        Caption = 'Colour Positions';
                        ToolTip = 'Colour Positions';
                        Image = NewSparkle;
                        RunObject = page "BET FN Colour Position";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.", "Colour Position");
                        Visible = ColourPosNewVisible;
                    }
                    action(ColourPos)
                    {
                        ApplicationArea = All;
                        Caption = 'Colour Positions';
                        ToolTip = 'Colour Positions';
                        Image = Approve;
                        RunObject = page "BET FN Colour Position";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.", "Colour Position");
                        Visible = ColourPosVisible;
                    }
                    action(ColourMatrixNew)
                    {
                        ApplicationArea = All;
                        Caption = 'Colour Matrix';
                        ToolTip = 'Colour Matrix';
                        Image = NewSparkle;
                        RunObject = page "BET FN Colour Position Matrix";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.", Colour, "Line No.");
                        Visible = ColourMatrixNewVisible;
                    }
                    action(ColourMatrix)
                    {
                        ApplicationArea = All;
                        Caption = 'Colour Matrix';
                        ToolTip = 'Colour Matrix';
                        Image = Approve;
                        RunObject = page "BET FN Colour Position Matrix";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.", Colour, "Line No.");
                        Visible = ColourMatrixVisible;
                    }
                }
                group(Admeasurements)
                {
                    Caption = 'Admeasurements';
                    Image = Column;
                    action(AdmScaleDesignNew)
                    {
                        ApplicationArea = All;
                        Caption = 'Design';
                        ToolTip = 'Design';
                        Image = NewSparkle;
                        Visible = AdmScaleDesignNewVisible;

                        trigger OnAction()
                        var
                            BETFNAdmeasurementScale: Record "BET FN Admeasurement Scale";
                            BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
                        begin
                            BETFNSizeRunsAssigned.Reset();
                            BETFNSizeRunsAssigned.SetCurrentKey("Item No.");
                            BETFNSizeRunsAssigned.SetRange("Item No.", Rec."No.");
                            if not BETFNSizeRunsAssigned.IsEmpty() then;

                            BETFNAdmeasurementScale.Reset();
                            BETFNAdmeasurementScale.SetRange("Item No.", Rec."No.");
                            if BETFNAdmeasurementScale.IsEmpty() then
                                BETFNAdmeasurementScale.CreateAdmeasurement(Rec);
                        end;
                    }
                    action(AdmScaleDesign)
                    {
                        ApplicationArea = All;
                        Caption = 'Design';
                        ToolTip = 'Design';
                        Image = Approve;
                        RunObject = page "BET FN Admeasurement Scale Lt";
                        RunPageLink = "Item No." = field("No.");
                        Visible = AdmScaleDesignVisible;
                    }
                    action(AdmScaleMonitoringNew)
                    {
                        ApplicationArea = All;
                        Caption = 'Monitoring';
                        ToolTip = 'Monitoring';
                        Image = NewSparkle;
                        Visible = AdmScaleMonitoringNewVisible;

                        trigger OnAction()
                        var
                            BETFNAdmeasProdDvlpmt: Record "BET FN Admeas Prod Dvlpmt";
                        begin
                            BETFNAdmeasProdDvlpmt.CreateAdmeasurement(Rec);
                        end;
                    }
                    action(AdmScaleMonitoring)
                    {
                        ApplicationArea = All;
                        Caption = 'Monitoring';
                        ToolTip = 'Monitoring';
                        Image = Approve;
                        RunObject = page "BET FN Admeas Prod Dvlpmt Lt";
                        RunPageLink = "Item No." = field("No.");
                        Visible = AdmScaleMonitoringVisible;
                    }
                }
                action(Calc)
                {
                    ApplicationArea = All;
                    Caption = 'Calculations';
                    ToolTip = 'Calculations';
                    Image = Approve;
                    RunObject = page "BET FN Calculation List";
                    RunPageLink = "Item No." = field("No.");
                    RunPageView = sorting("Item No.", Season);
                    Visible = CalcVisible;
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
                    RunObject = page "Item Card";
                    RunPageLink = "No." = field("No.");
                }
                action("Show Picture")
                {
                    ApplicationArea = All;
                    Caption = 'Show Picture';
                    ToolTip = 'Show Picture';
                    Image = Picture;
                    RunObject = page "BET FN Model Picture";
                    RunPageLink = "No." = field("No.");
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#15365 Pending removal - action will be removed in future.';
                    ObsoleteTag = '21.1';
                }
                group("E&ntries")
                {
                    Caption = 'Entries';
                    Image = Entries;
                    action("Ledger E&ntries")
                    {
                        ApplicationArea = All;
                        Caption = 'Ledger Entries';
                        ToolTip = 'View the history of transactions that have been posted for the selected record.';
                        Image = ItemLedger;
                        RunObject = page "Item Ledger Entries";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.")
                                      order(descending);
                        ShortcutKey = 'Ctrl+F7';
                    }
                    action("&Reservation Entries")
                    {
                        ApplicationArea = All;
                        Caption = 'Reservation Entries';
                        ToolTip = 'View all reservations that are made for the item, either manually or automatically.';
                        Image = ReservationLedger;
                        RunObject = page "Reservation Entries";
                        RunPageLink = "Reservation Status" = const(Reservation),
                                      "Item No." = field("No.");
                        RunPageView = sorting("Item No.", "Variant Code", "Location Code", "Reservation Status");
                    }
                    action("&Phys. Inventory Ledger Entries")
                    {
                        ApplicationArea = Warehouse;
                        Caption = 'Phys. Inventory Ledger Entries';
                        ToolTip = 'View how many units of the item you had in stock at the last physical count.';
                        Image = PhysicalInventoryLedger;
                        RunObject = page "Phys. Inventory Ledger Entries";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.");
                    }
                    action("&Value Entries")
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Value Entries';
                        ToolTip = 'View the history of posted amounts that affect the value of the item. Value entries are created for every transaction with the item.';
                        Image = ValueLedger;
                        RunObject = page "Value Entries";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.");
                    }
                    action("Warehouse Entries")
                    {
                        ApplicationArea = Warehouse;
                        Caption = 'Warehouse Entries';
                        ToolTip = 'View the history of quantities that are registered for the item in warehouse activities. ';
                        Image = Warehouse;
                        RunObject = page "Warehouse Entries";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.", "Location Code", "Variant Code", "Bin Type Code", "Unit of Measure Code", "Lot No.", "Serial No.", Dedicated);
                    }
                    action("Stock Value Entry")
                    {
                        ApplicationArea = All;
                        Caption = 'Stock Value Entries';
                        ToolTip = 'Stock Value Entries';
                        Image = CostLedger;
                        RunObject = page "BET FN Stock Value Entries";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.");
                    }
                    action("Item &Tracking Entries")
                    {
                        ApplicationArea = All;
                        Caption = 'Item Tracking Entries';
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
                        RunObject = page "Application Worksheet";
                    }
                    action("Deducer Entries")
                    {
                        ApplicationArea = All;
                        Caption = 'Deducer Entries';
                        ToolTip = 'Deducer Entries';
                        Image = ValueLedger;
                        RunObject = page "BET FN Price Mgt Entries";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Entry No.");
                    }
                    action("Sales Bonus Entries")
                    {
                        ApplicationArea = All;
                        Caption = 'Sales Bonus Entries';
                        ToolTip = 'Sales Bonus Entries';
                        Image = EntriesList;
                        RunObject = page "BET FN Sales Bonus Entries";
                        RunPageLink = "Item No." = field("No.");
                    }
                    action("Correction Entries")
                    {
                        ApplicationArea = All;
                        Caption = 'Correction Entries';
                        ToolTip = 'Correction Entries';
                        Image = EntriesList;
                        RunObject = page "BET FN Correction Entry Item";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.", "Correction Done");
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
                        ShortcutKey = 'F7';
                        Visible = false;
                        Enabled = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#22612 Pending removal - action will be replaced by new action Item Statistics';
                        ObsoleteTag = '21.3';

                        trigger OnAction()
                        var
                            ItemStatistics: Page "Item Statistics";
                        begin
                            ItemStatistics.SetItem(Rec);
                            ItemStatistics.RunModal();
                        end;
                    }
                    action("Item Statistics")
                    {
                        ApplicationArea = All;
                        Caption = 'Statistics';
                        ToolTip = 'View statistical information, such as the value of posted entries, for the record.';
                        Image = Statistics;
                        ShortcutKey = 'F7';

                        trigger OnAction()
                        var
                            ItemStatistics: Page "Item Statistics";
                        begin
                            ItemStatistics.SetItem(Rec);
                            ItemStatistics.RunModal();
                        end;
                    }
                    action("Entry Statistics")
                    {
                        ApplicationArea = All;
                        Caption = 'Entry Statistics';
                        ToolTip = 'View statistics for item ledger entries.';
                        Image = EntryStatistics;
                        RunObject = page "Item Entry Statistics";
                        RunPageLink = "No." = field("No."),
                                      "Date Filter" = field("Date Filter"),
                                      "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"),
                                      "Global Dimension 2 Filter" = field("Global Dimension 2 Filter"),
                                      "Location Filter" = field("Location Filter"),
                                      "Drop Shipment Filter" = field("Drop Shipment Filter"),
                                      "Variant Filter" = field("Variant Filter");
                    }
                    action("T&urnover")
                    {
                        ApplicationArea = All;
                        Caption = 'Turnover';
                        ToolTip = 'View a detailed account of item turnover by periods after you have set the relevant filters for location and variant.';
                        Image = Turnover;
                        RunObject = page "Item Turnover";
                        RunPageLink = "No." = field("No."),
                                      "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"),
                                      "Global Dimension 2 Filter" = field("Global Dimension 2 Filter"),
                                      "Location Filter" = field("Location Filter"),
                                      "Drop Shipment Filter" = field("Drop Shipment Filter"),
                                      "Variant Filter" = field("Variant Filter");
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
                        ToolTip = 'Items by Location';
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
                        ToolTip = 'Items by colours and sizes';
                        Image = ItemTrackingLines;
                        trigger OnAction()
                        var
                            BETFNInventoryMatrix: Page "BET FN Inventory Matrix";
                        begin
                            BETFNInventoryMatrix.SetItemFilter(Rec."No.");
                            BETFNInventoryMatrix.SetOnlyItemWithInv(true);
                            BETFNInventoryMatrix.Run();
                        end;
                    }
                    action("Advanced Inventory Information")
                    {
                        ApplicationArea = All;
                        Caption = 'Advanced Inventory Information';
                        ToolTip = 'Advanced Inventory Information';
                        Image = ItemTracing;

                        trigger OnAction()
                        var
                            BETFNAdvancedInventoryInfo: Page "BET FN Advanced Inventory Info";
                        begin
                            Clear(BETFNAdvancedInventoryInfo);
                            BETFNAdvancedInventoryInfo.SetItemFilter(Rec."No.");
                            BETFNAdvancedInventoryInfo.Run();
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
                        ToolTip = 'Event';
                        Image = "Event";

                        trigger OnAction()
                        begin
                            ItemAvailabilityFormsMgt.ShowItemAvailFromItem(Rec, ItemAvailabilityFormsMgt.ByEvent());
                        end;
                    }
                    action(Period)
                    {
                        ApplicationArea = All;
                        Caption = 'Period';
                        ToolTip = 'Period';
                        Image = ItemAvailabilitybyPeriod;
                        RunObject = page "Item Availability by Periods";
                        RunPageLink = "No." = field("No."),
                                      "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"),
                                      "Global Dimension 2 Filter" = field("Global Dimension 2 Filter"),
                                      "Location Filter" = field("Location Filter"),
                                      "Drop Shipment Filter" = field("Drop Shipment Filter"),
                                      "Variant Filter" = field("Variant Filter");
                    }
                    action("Item Variant")
                    {
                        ApplicationArea = All;
                        Caption = 'Item Variant';
                        ToolTip = 'Item Variant';
                        Image = ItemAvailability;
                        RunObject = page "Item Availability by Variant";
                        RunPageLink = "No." = field("No."),
                                      "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"),
                                      "Global Dimension 2 Filter" = field("Global Dimension 2 Filter"),
                                      "Location Filter" = field("Location Filter"),
                                      "Drop Shipment Filter" = field("Drop Shipment Filter"),
                                      "Variant Filter" = field("Variant Filter");
                    }
                    action(Location)
                    {
                        ApplicationArea = All;
                        Caption = 'Location';
                        ToolTip = 'Location';
                        Image = ItemAvailbyLoc;
                        RunObject = page "Item Availability by Location";
                        RunPageLink = "No." = field("No."),
                                      "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"),
                                      "Global Dimension 2 Filter" = field("Global Dimension 2 Filter"),
                                      "Location Filter" = field("Location Filter"),
                                      "Drop Shipment Filter" = field("Drop Shipment Filter"),
                                      "Variant Filter" = field("Variant Filter");
                    }
                    action("BOM Level")
                    {
                        ApplicationArea = All;
                        Caption = 'BOM Level';
                        ToolTip = 'BOM Level';
                        Image = BOMLevel;

                        trigger OnAction()
                        begin
                            ItemAvailabilityFormsMgt.ShowItemAvailFromItem(Rec, ItemAvailabilityFormsMgt.ByBOM());
                        end;
                    }
                    action(Timeline)
                    {
                        ApplicationArea = All;
                        Caption = 'Timeline';
                        ToolTip = 'Timeline';
                        Image = Timeline;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#28322 - Pending removal - action will be removed in the future';
                        ObsoleteTag = '23.0';
                        Visible = false;

                        trigger OnAction()
                        begin
                            Rec.ShowTimelineFromItem(Rec);
                        end;
                    }
                    action(Calculated)
                    {
                        ApplicationArea = All;
                        Caption = 'Calculated';
                        ToolTip = 'Calculated';
                        Image = ItemAvailability;
                        RunObject = page "BET FN Whole Sale Availability";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.", "Colour Code");
                    }
                    action("<Item Availibility Matrix>")
                    {
                        ApplicationArea = All;
                        Caption = 'Item Availibility Matrix';
                        ToolTip = 'View the availability for an item.';
                        Image = CalculateLines;

                        trigger OnAction()
                        var
                            BETFNItemAvailabilityMtx: Page "BET FN Item Availability Mtx";
                        begin
                            Clear(BETFNItemAvailabilityMtx);
                            BETFNItemAvailabilityMtx.SetItemNoFilter(Rec."No.");
                            BETFNItemAvailabilityMtx.RunModal();
                        end;
                    }
                }
                action("Co&mments")
                {
                    ApplicationArea = All;
                    Caption = 'Comments';
                    ToolTip = 'View or add comments for the record.';
                    Image = ViewComments;
                    RunObject = page "Comment Sheet";
                    RunPageLink = "Table Name" = const(Item),
                                  "No." = field("No.");
                }
                group("Item Details")
                {
                    Caption = 'Item Details';
                    Image = ViewDetails;
                    action(Colours)
                    {
                        ApplicationArea = All;
                        Caption = 'Colours';
                        ToolTip = 'Colours';
                        Image = Category;
                        RunObject = page "BET FN Assigned Colours";
                        RunPageLink = "Item No." = field("No.");
                    }
                    action("Size Runs")
                    {
                        ApplicationArea = All;
                        Caption = 'Size Runs';
                        ToolTip = 'Size Runs';
                        Image = ShowMatrix;
                        RunObject = page "BET FN Assigned Size Runs";
                        RunPageLink = "Item No." = field("No.");
                    }
                    action(Lots)
                    {
                        ApplicationArea = All;
                        Caption = 'Lots';
                        ToolTip = 'Lots';
                        Image = Lot;
                        RunObject = page "BET FN Lot List";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.", "Lot Code");
                    }
                    action("Ident Nos.")
                    {
                        ApplicationArea = All;
                        Caption = 'Ident Nos.';
                        ToolTip = 'Ident Nos.';
                        Image = SerialNo;
                        RunObject = page "BET FN Identification Nos Lt";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.");
                    }
                    action(EAN)
                    {
                        ApplicationArea = All;
                        Caption = 'EAN';
                        ToolTip = 'EAN';
                        Image = BarCode;
                        RunObject = page "BET FN EAN List";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.");
                    }
                    action("&Oversizes")
                    {
                        ApplicationArea = All;
                        Caption = 'Oversizes';
                        ToolTip = 'Oversizes';
                        Image = Segment;
                        RunObject = page "BET FN Item Oversizes";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.", "Size Run", Size);
                    }
                    action("Retail Actions")
                    {
                        ApplicationArea = All;
                        Caption = 'Retail Actions';
                        ToolTip = 'Retail Actions';
                        Image = "Action";
                        RunObject = page "BET FN Retail Actions";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.", Action);
                    }
                    action("&Units of Measure")
                    {
                        ApplicationArea = All;
                        Caption = 'Units of Measure';
                        ToolTip = 'Set up the different units that the item can be traded in, such as piece, box, or hour.';
                        Image = UnitOfMeasure;
                        RunObject = page "Item Units of Measure";
                        RunPageLink = "Item No." = field("No.");
                    }
                    action("Va&riants")
                    {
                        ApplicationArea = All;
                        Caption = 'Variants';
                        ToolTip = 'View or edit the item''s variants. Instead of setting up each color of an item as a separate item, you can set up the various colors as variants of the item.';
                        Image = ItemVariant;
                        RunObject = page "Item Variants";
                        RunPageLink = "Item No." = field("No.");
                    }
                    action("Washing Labels")
                    {
                        ApplicationArea = All;
                        Caption = 'Washing Labels';
                        ToolTip = 'Washing Labels';
                        Image = Picture;
                        RunObject = page "BET FN Assigned Washing Labels";
                        RunPageLink = "Item No." = field("No.");
                    }
                    action("&Keep in Stock Quantities")
                    {
                        ApplicationArea = All;
                        Caption = 'Keep in Stock Quantities';
                        ToolTip = 'Keep in Stock Quantities';
                        Image = SKU;
                        RunObject = page "BET FN Keep In Stock Qty Lt";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.", "Variant Code", "Location Code", "Starting Date");
                    }
                    action("Item Re&ferences")
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Item References';
                        Image = Change;
                        RunObject = page "Item Reference Entries";
                        RunPageLink = "Item No." = field("No.");
                        ToolTip = 'Set up a customer''s or vendor''s own identification of the item. Item references to the customer''s item number means that the item number is automatically shown on sales documents instead of the number that you use.';
                    }
                    action("Substituti&ons")
                    {
                        ApplicationArea = All;
                        Caption = 'Substitutions';
                        ToolTip = 'View substitute items that are set up to be sold instead of the item.';
                        Image = ItemSubstitution;
                        RunObject = page "Item Substitution Entry";
                        RunPageLink = Type = const(Item),
                                      "No." = field("No.");
                    }
                    action("Nonstoc&k Items")
                    {
                        ApplicationArea = All;
                        Caption = 'Nonstock Items';
                        ToolTip = 'View the list of items that you do not carry in inventory.';
                        Image = NonStockItem;
                        RunObject = page "Catalog Item List";
                    }
                    action("&Bin Contents")
                    {
                        ApplicationArea = All;
                        Caption = 'Bin Contents';
                        ToolTip = 'View the bin content. A bin can hold several different items. Each item that has been fixed to the bin, placed in the bin, or for which the bin is the default bin appears in this window as a separate line. Some of the fields on the lines contain information about the bin for which you are creating bin content, for example, the bin ranking, and you cannot change these values.';
                        Image = BinContent;
                        RunObject = page "Bin Content";
                        RunPageLink = "Item No." = field("No.");
                    }
                    action(AdvancedTexts)
                    {
                        ApplicationArea = All;
                        Caption = 'Advanced Texts';
                        ToolTip = 'Advanced Texts';
                        Image = Text;

                        trigger OnAction()
                        var
                            BETFNAdvancedTextMgt: Codeunit "BET FN Advanced Text Mgt";
                            RecRef: RecordRef;
                        begin
                            // Fashion TB
                            RecRef.GetTable(Rec);
                            BETFNAdvancedTextMgt.EditAdvancedText(RecRef, true);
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
                        RunObject = page "Assembly Orders";
                        RunPageLink = "Item No." = field("No.");
                    }
                    action("Assembly Lines")
                    {
                        ApplicationArea = All;
                        Caption = 'Assembly Lines';
                        ToolTip = 'Assembly Lines';
                        Image = AssemblyOrder;
                        RunObject = page "Assembly Lines";
                        RunPageLink = "No." = field("No."),
                                      Type = const(Item);
                        RunPageView = sorting(Type, "No.");
                    }
                }
                action(Translations)
                {
                    ApplicationArea = All;
                    Caption = 'Translations';
                    ToolTip = 'View or edit translated item descriptions. Translated item descriptions are automatically inserted on documents according to the language code.';
                    Image = Translations;
                    RunObject = page "Item Translations";
                    RunPageLink = "Item No." = field("No.");
                }
                action(Identifiers)
                {
                    ApplicationArea = All;
                    Caption = 'Identifiers';
                    ToolTip = 'View a unique identifier for each item that you want warehouse employees to keep track of within the warehouse when using handheld devices. The item identifier can include the item number, the variant code and the unit of measure.';
                    Image = BarCode;
                    RunObject = page "Item Identifiers";
                    RunPageLink = "Item No." = field("No.");
                    RunPageView = sorting("Item No.", "Variant Code", "Unit of Measure Code");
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
                    Caption = 'Assembly';
                    Image = AssemblyBOM;
                    action(AssemblyBOM)
                    {
                        ApplicationArea = All;
                        Caption = 'Assembly BOM';
                        ToolTip = 'View or edit the bill of material that specifies which items and resources are required to assemble the assembly item.';
                        Image = BOM;
                        RunObject = page "Assembly BOM";
                        RunPageLink = "Parent Item No." = field("No.");
                    }
                    action("Where-Used")
                    {
                        ApplicationArea = All;
                        Caption = 'Where-Used';
                        ToolTip = 'View a list of production BOMs in which the item is used.';
                        Image = Track;
                        RunObject = page "Where-Used List";
                        RunPageLink = Type = const(Item),
                                      "No." = field("No.");
                        RunPageView = sorting(Type, "No.");
                    }
                    action("Calc. Stan&dard Cost")
                    {
                        ApplicationArea = All;
                        Caption = 'Calc. Standard Cost';
                        ToolTip = 'Calc. Standard Cost';
                        Image = CalculateCost;

                        trigger OnAction()
                        begin
                            Clear(CalculateStandardCost);
                            CalculateStandardCost.CalcItem(Rec."No.", true);
                        end;
                    }
                    action("Calc. Unit Price")
                    {
                        ApplicationArea = All;
                        Caption = 'Calc. Unit Price';
                        ToolTip = 'Calc. Unit Price';
                        Image = SuggestItemPrice;

                        trigger OnAction()
                        begin
                            Clear(CalculateStandardCost);
                            CalculateStandardCost.CalcAssemblyItemPrice(Rec."No.")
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
                        RunObject = page "Production BOM";
                        RunPageLink = "No." = field("Production BOM No.");
                    }
                    action(Action1117300014)
                    {
                        ApplicationArea = Manufacturing;
                        Caption = 'Where-Used';
                        ToolTip = 'View a list of production BOMs in which the item is used.';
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
                        Caption = 'Calc. Standard Cost';
                        ToolTip = 'Calc. Standard Cost';
                        Image = CalculateCost;

                        trigger OnAction()
                        begin
                            Clear(CalculateStandardCost);
                            CalculateStandardCost.CalcItem(Rec."No.", false);
                        end;
                    }
                }
            }
            group("S&ales")
            {
                Caption = 'Sales';
                Image = Sales;
                action(SalesPriceLists)
                {
                    AccessByPermission = tabledata "Sales Price Access" = R;
                    ApplicationArea = Basic, Suite;
                    Caption = 'Sales Prices';
                    Image = Price;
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
                    AccessByPermission = tabledata "Sales Discount Access" = R;
                    ApplicationArea = Basic, Suite;
                    Caption = 'Sales Discounts';
                    Image = LineDiscount;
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
                action("Prepa&yment Percentages")
                {
                    ApplicationArea = All;
                    Caption = 'Prepayment Percentages';
                    ToolTip = 'View or edit the percentages of the price that can be paid as a prepayment.';
                    Image = PrepaymentPercentages;
                    RunObject = page "Sales Prepayment Percentages";
                    RunPageLink = "Item No." = field("No.");
                }
                action("Sales Bonus")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Bonus';
                    ToolTip = 'Sales Bonus';
                    Image = TeamSales;
                    RunObject = page "BET FN Sales Bonus Item";
                    RunPageLink = Type = const(Item),
                                  Code = field("No.");
                    RunPageView = sorting(Type, Code)
                                  where(Type = const(Item));
                }
                group(Documents)
                {
                    Caption = 'Documents';
                    Image = Documents;
                    action(Orders)
                    {
                        ApplicationArea = All;
                        Caption = 'Sales Orders';
                        ToolTip = 'View a list of ongoing orders for the item.';
                        Image = "Order";
                        RunObject = page "Sales Orders";
                        RunPageLink = Type = const(Item),
                                      "No." = field("No.");
                        RunPageView = sorting("Document Type", Type, "No.");
                    }
                    action("Return Orders")
                    {
                        ApplicationArea = All;
                        Caption = 'Return Orders';
                        ToolTip = 'Open the list of ongoing return orders.';
                        Image = ReturnOrder;
                        RunObject = page "Sales Return Orders";
                        RunPageLink = Type = const(Item),
                                      "No." = field("No.");
                        RunPageView = sorting("Document Type", Type, "No.");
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
                        RunObject = page "Whse. Shipment Lines";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.", "Location Code", "Variant Code", "Due Date");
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
                        ToolTip = 'Open the list of posted warehouse shipments.';
                        Image = PostedShipment;
                        RunObject = page "Posted Whse. Shipment Lines";
                        RunPageLink = "Item No." = field("No.");
                    }
                    action("Sales Shipments")
                    {
                        ApplicationArea = All;
                        Caption = 'Posted Sales Shipments';
                        ToolTip = 'Open the list of posted sales shipments.';
                        Image = PostedShipment;
                        RunObject = page "Posted Sales Shipment Lines";
                        RunPageLink = "No." = field("No.");
                    }
                    action("Posted Invoices")
                    {
                        ApplicationArea = All;
                        Caption = 'Posted Sales Invoices';
                        ToolTip = 'Open the list of posted sales invoices.';
                        Image = PostedTaxInvoice;
                        RunObject = page "Posted Sales Invoice Lines";
                        RunPageLink = "No." = field("No.");
                    }
                    action("Posted Credit Memos")
                    {
                        ApplicationArea = All;
                        Caption = 'Posted Sales Credit Memos';
                        ToolTip = 'Open the list of posted sales credit memos.';
                        Image = PostedCreditMemo;
                        RunObject = page "Posted Sales Credit Memo Lines";
                        RunPageLink = "No." = field("No.");
                    }
                }
            }
            group("&Purchases")
            {
                Caption = 'Purchases';
                Image = Purchasing;
                action("Ven&dors")
                {
                    ApplicationArea = All;
                    Caption = 'Vendors';
                    ToolTip = 'Vendors';
                    Image = Vendor;
                    RunObject = page "Item Vendor Catalog";
                    RunPageLink = "Item No." = field("No.");
                    RunPageView = sorting("Item No.");
                }
                action(PurchPriceLists)
                {
                    AccessByPermission = tabledata "Purchase Price Access" = R;
                    ApplicationArea = Suite;
                    Caption = 'Purchase Prices';
                    Image = Price;
                    ToolTip = 'Set up purchase prices for the item. An item price is automatically granted on invoice lines when the specified criteria are met, such as vendor, quantity, or ending date.';

                    trigger OnAction()
                    begin
                        Rec.ShowPriceListLines(Enum::"Price Type"::Purchase, Enum::"Price Amount Type"::Price);
                        UpdateSpecialPriceListsTxt(Enum::"Price Type"::Purchase);
                    end;
                }
                action(PurchPriceListsDiscounts)
                {
                    AccessByPermission = tabledata "Purchase Discount Access" = R;
                    ApplicationArea = Suite;
                    Caption = 'Purchase Discounts';
                    Image = LineDiscount;
                    ToolTip = 'Set up purchase discounts for the item. An item discount is automatically granted on invoice lines when the specified criteria are met, such as vendor, quantity, or ending date.';

                    trigger OnAction()
                    begin
                        Rec.ShowPriceListLines(Enum::"Price Type"::Purchase, Enum::"Price Amount Type"::Discount);
                        UpdateSpecialPriceListsTxt(Enum::"Price Type"::Purchase);
                    end;
                }
                action(Action1117300089)
                {
                    ApplicationArea = All;
                    Caption = 'Prepayment Percentages';
                    ToolTip = 'Prepayment Percentages';
                    Image = PrepaymentPercentages;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Prepayment Percentages';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = page "Purchase Prepmt. Percentages";
                    RunPageLink = "Item No." = field("No.");
                }
                action("Prepayment Percentages")
                {
                    ApplicationArea = All;
                    Caption = 'Prepayment Percentages';
                    ToolTip = 'Prepayment Percentages.';
                    Image = PrepaymentPercentages;
                    RunObject = page "Purchase Prepmt. Percentages";
                    RunPageLink = "Item No." = field("No.");
                }
                action("Pla&nned Delivery Dates")
                {
                    ApplicationArea = All;
                    Caption = 'Planned Delivery Dates';
                    ToolTip = 'Planned Delivery Dates';
                    Image = CalendarWorkcenter;

                    trigger OnAction()
                    var
                        BETFNFashionSetup: Record "BET FN Fashion Setup";
                        BETFNProductPlanning: Record "BET FN Product Planning";
                        NoProductPlanDefinedErr: Label 'No Product Plan defined for Season %1.', Comment = '%1';
                    begin
                        BETFNFashionSetup.Get();
                        BETFNFashionSetup.TestField(BETFNFashionSetup."Current Purchase Season");
                        if not BETFNProductPlanning.PlanExistsForItem(Rec, BETFNProductPlanning) then
                            Error(NoProductPlanDefinedErr, BETFNFashionSetup."Current Purchase Season")
                        else
                            Page.RunModal(0, BETFNProductPlanning);
                    end;
                }
                group(Action1117300083)
                {
                    Caption = 'Documents';
                    Image = Documents;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - group will be replaced by new group Documents Group';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    action(Action1117300082)
                    {
                        ApplicationArea = All;
                        Caption = 'Purchase Orders';
                        ToolTip = 'Purchase Orders';
                        Image = Document;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Purchase Orders';
                        ObsoleteTag = '21.4';
                        Visible = false;
                        Enabled = false;
                        RunObject = page "Purchase Orders";
                        RunPageLink = Type = const(Item),
                                      "No." = field("No.");
                        RunPageView = sorting("Document Type", Type, "No.");
                    }
                    action(Action1117300081)
                    {
                        ApplicationArea = All;
                        Caption = 'Return Orders';
                        ToolTip = 'Open the list of ongoing return orders.';
                        Image = ReturnOrder;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Return Orders2';
                        ObsoleteTag = '21.4';
                        Visible = false;
                        Enabled = false;
                        RunObject = page "Purchase Return Orders";
                        RunPageLink = Type = const(Item),
                                      "No." = field("No.");
                        RunPageView = sorting("Document Type", Type, "No.");
                    }
                }
                group("Documents Group")
                {
                    Caption = 'Documents';
                    Image = Documents;
                    action("Purchase Orders")
                    {
                        ApplicationArea = All;
                        Caption = 'Purchase Orders';
                        ToolTip = 'Purchase Orders.';
                        Image = Document;
                        RunObject = page "Purchase Orders";
                        RunPageLink = Type = const(Item),
                                      "No." = field("No.");
                        RunPageView = sorting("Document Type", Type, "No.");
                    }
                    action("Return Orders2")
                    {
                        ApplicationArea = All;
                        Caption = 'Return Orders';
                        ToolTip = 'Return orders.';
                        Image = ReturnOrder;
                        RunObject = page "Purchase Return Orders";
                        RunPageLink = Type = const(Item),
                                      "No." = field("No.");
                        RunPageView = sorting("Document Type", Type, "No.");
                    }
                    action(Advices)
                    {
                        ApplicationArea = All;
                        Caption = 'Advices';
                        ToolTip = 'Advices';
                        Image = ViewDocumentLine;
                        RunObject = page "BET FN Advice Lines";
                        RunPageLink = "Item No." = field("No.");
                        RunPageView = sorting("Item No.", Colour, "Size Run", "Expected Receipt Date", "Location Code", Size);
                    }
                    action("Quality Check Documents")
                    {
                        ApplicationArea = All;
                        Caption = 'Quality Checks';
                        ToolTip = 'Quality Checks';
                        Image = Documents;
                        RunObject = page "BET FN Quality Checksum";
                        RunPageLink = "Item No." = field("No.");
                    }
                }
                group(Action1117300073)
                {
                    Caption = 'Posted Documents';
                    Image = PostBatch;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - group will be replaced by new group Posted Documents Group';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    action(Action1117300071)
                    {
                        ApplicationArea = All;
                        Caption = 'Posted Invoices';
                        ToolTip = 'Posted Invoices';
                        Image = PostedVendorBill;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Posted Invoices2';
                        ObsoleteTag = '21.4';
                        Visible = false;
                        Enabled = false;
                        RunObject = page "Posted Purchase Invoice Lines";
                        RunPageLink = "No." = field("No.");
                        RunPageView = sorting(Type, "No.", "Variant Code");
                    }
                    action(Action1117300070)
                    {
                        ApplicationArea = All;
                        Caption = 'Posted Credit Memos';
                        ToolTip = 'Posted Credit Memos';
                        Image = PostedCreditMemo;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Posted Credit Memos2';
                        ObsoleteTag = '21.4';
                        Visible = false;
                        Enabled = false;
                        RunObject = page "Posted Purchase Cr. Memo Lines";
                        RunPageLink = "No." = field("No.");
                    }
                }
                group("Posted Documents Group")
                {
                    Caption = 'Posted Documents';
                    Image = PostBatch;
                    action("Purchase Receipts")
                    {
                        ApplicationArea = All;
                        Caption = 'Purchase Receipts';
                        ToolTip = 'Purchase Receipts';
                        Image = ShipmentLines;
                        RunObject = page "Posted Purchase Receipt Lines";
                        RunPageLink = "No." = field("No.");
                    }
                    action("Posted Invoices2")
                    {
                        ApplicationArea = All;
                        Caption = 'Posted Invoices';
                        ToolTip = 'Posted Invoices.';
                        Image = PostedVendorBill;
                        RunObject = page "Posted Purchase Invoice Lines";
                        RunPageLink = "No." = field("No.");
                        RunPageView = sorting(Type, "No.", "Variant Code");
                    }
                    action("Posted Credit Memos2")
                    {
                        ApplicationArea = All;
                        Caption = 'Posted Credit Memos';
                        ToolTip = 'Posted Credit Memos.';
                        Image = PostedCreditMemo;
                        RunObject = page "Posted Purchase Cr. Memo Lines";
                        RunPageLink = "No." = field("No.");
                    }
                    action("Posted Advices")
                    {
                        ApplicationArea = All;
                        Caption = 'Posted Advices';
                        ToolTip = 'Posted Advices';
                        Image = ViewDocumentLine;
                        RunObject = page "BET FN Posted Advice Lines";
                        RunPageLink = "Item No." = field("No.");
                    }
                }
            }
        }
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                Image = "Action";
                action(CopyItem)
                {
                    AccessByPermission = tabledata Item = I;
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
                    ToolTip = 'Create Item Variants';
                    Image = New;

                    trigger OnAction()
                    var
                        ItemVariant: Record "Item Variant";
                        BETFNCreateVariantsView: Page "BET FN Create Variants View";
                    begin
                        if Rec."BET FN Identification Nos Type" = Rec."BET FN Identification Nos Type"::Default then begin
                            ItemVariant.Reset();
                            ItemVariant.SetRange(ItemVariant."Item No.", Rec."No.");
                            ItemVariant.FilterGroup(2);
                            Page.RunModal(Page::"Item Variants", ItemVariant);
                        end else begin
                            Clear(BETFNCreateVariantsView);
                            BETFNCreateVariantsView.DefItem(Rec."No.");
                            BETFNCreateVariantsView.RunModal();
                        end;
                    end;
                }
                action("Create &EAN Numbers")
                {
                    ApplicationArea = All;
                    Caption = 'Create EAN-Code';
                    ToolTip = 'Create EAN-Code';
                    Image = New;

                    trigger OnAction()
                    var
                        BETFNItemFunctions: Codeunit "BET FN Item Functions";
                        ConfirmManagement: Codeunit "Confirm Management";
                        CreateEanCardQst: Label 'Create EAN Codes now?';
                    begin
                        if not ConfirmManagement.GetResponse(CreateEanCardQst, false) then
                            exit;
                        BETFNItemFunctions.CreateEANCards_FN(Rec);
                    end;
                }
                action("Create &Lots")
                {
                    ApplicationArea = All;
                    Caption = 'Create Lots';
                    ToolTip = 'Create Lots';
                    Image = NewLotProperties;

                    trigger OnAction()
                    var
                        BETFNLotMgt: Codeunit "BET FN Lot Mgt";
                    begin
                        BETFNLotMgt.CreateLot(Rec);
                    end;
                }
                action(CalcNew)
                {
                    ApplicationArea = All;
                    Caption = 'Create Calculation';
                    ToolTip = 'Create Calculation';
                    Image = NewDocument;
                    Visible = CalcNewVisible;

                    RunObject = page "BET FN Calculation";
                    RunPageLink = Season = field("BET FN Season"),
                                        "Item No." = field("No.");
                    RunPageMode = Create;
                }
            }
        }
        area(Promoted)
        {
            group(Category_New)
            {
                Caption = 'New', Comment = 'Generated from the PromotedActionCategories property index 0.';

                actionref("Create &Variants_Promoted"; "Create &Variants")
                {
                }
                actionref("Create &EAN Numbers_Promoted"; "Create &EAN Numbers")
                {
                }
                actionref("Create &Lots_Promoted"; "Create &Lots")
                {
                }
                actionref(CalcNew_Promoted; CalcNew)
                {
                }
                actionref(PurchPriceLists_Promoted; PurchPriceLists)
                {
                }
                actionref(PurchPriceListsDiscounts_Promoted; PurchPriceListsDiscounts)
                {
                }
            }
            group(Category_Report)
            {
                Caption = 'Report', Comment = 'Generated from the PromotedActionCategories property index 2.';
            }
            group(Category_Category4)
            {
                Caption = 'Model', Comment = 'Generated from the PromotedActionCategories property index 3.';

                actionref(BETFNExtDocsNew_Promoted; BETFNExtDocsNew)
                {
                }
                actionref(BETFNExtDocs_Promoted; BETFNExtDocs)
                {
                }
                actionref(ProcessChainNew_Promoted; ProcessChainNew)
                {
                }
                actionref(ProcessChain_Promoted; ProcessChain)
                {
                }
                actionref(PropertiesNew_Promoted; PropertiesNew)
                {
                }
                actionref(Properties_Promoted; Properties)
                {
                }
                actionref(MaterialNew_Promoted; MaterialNew)
                {
                }
                actionref(Material_Promoted; Material)
                {
                }
                actionref(ColourPosNew_Promoted; ColourPosNew)
                {
                }
                actionref(ColourPos_Promoted; ColourPos)
                {
                }
                actionref(ColourMatrixNew_Promoted; ColourMatrixNew)
                {
                }
                actionref(ColourMatrix_Promoted; ColourMatrix)
                {
                }
                actionref(AdmScaleDesignNew_Promoted; AdmScaleDesignNew)
                {
                }
                actionref(AdmScaleDesign_Promoted; AdmScaleDesign)
                {
                }
                actionref(AdmScaleMonitoringNew_Promoted; AdmScaleMonitoringNew)
                {
                }
                actionref(AdmScaleMonitoring_Promoted; AdmScaleMonitoring)
                {
                }
                actionref(Calc_Promoted; Calc)
                {
                }
            }
            group(Category_Category5)
            {
                Caption = 'Item', Comment = 'Generated from the PromotedActionCategories property index 4.';

                actionref("&Item Card_Promoted"; "&Item Card")
                {
                }
#pragma warning disable AL0432
                actionref("Show Picture_Promoted"; "Show Picture")
                {
                }
                actionref(Action1117300147_Promoted; Action1117300147)
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22612 Pending removal - action will be replaced by new action Item Statistics';
                    ObsoleteTag = '21.3';
                }
#pragma warning restore AL0432
                actionref("Item Statistics_Promoted"; "Item Statistics")
                {
                }
                actionref("Items by colours and sizes_Promoted"; "Items by colours and sizes")
                {
                }
                actionref("Advanced Inventory Information_Promoted"; "Advanced Inventory Information")
                {
                }
                actionref(Calculated_Promoted; Calculated)
                {
                }
                actionref("<Item Availibility Matrix>_Promoted"; "<Item Availibility Matrix>")
                {
                }
            }
            group(Category_Category6)
            {
                Caption = 'Export', Comment = 'Generated from the PromotedActionCategories property index 5.';

                actionref(SalesPriceLists_Promoted; SalesPriceLists)
                {
                }
                actionref(SalesPriceListsDiscounts_Promoted; SalesPriceListsDiscounts)
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        ItemCostMgt.CalculateAverageCost(Rec, AverageCostLCY, AverageCostACY);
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
        CalculateStandardCost: Codeunit "Calculate Standard Cost";
        ItemAvailabilityFormsMgt: Codeunit "Item Availability Forms Mgt";
        ItemCostMgt: Codeunit ItemCostManagement;
        AdmScaleDesignNewVisible: Boolean;
        AdmScaleDesignVisible: Boolean;
        AdmScaleMonitoringNewVisible: Boolean;
        AdmScaleMonitoringVisible: Boolean;
        BOMNewVisible: Boolean;
        BOMVisible: Boolean;
        CalcNewVisible: Boolean;
        CalcVisible: Boolean;
        ColourMatrixNewVisible: Boolean;
        ColourMatrixVisible: Boolean;
        ColourPosNewVisible: Boolean;
        ColourPosVisible: Boolean;
        DampenerPeriodEnable: Boolean;
        DampenerQtyEnable: Boolean;
        DivisionVisible: Boolean;
        ExtDocsNewVisible: Boolean;
        ExtDocsVisible: Boolean;
        FDim1Editable: Boolean;
        FDim2Editable: Boolean;
        FDim3Editable: Boolean;
        FDim4Editable: Boolean;
        FDim5Editable: Boolean;
        FDim6Editable: Boolean;
        FDim7Editable: Boolean;
        FDim8Editable: Boolean;
        FDim9Editable: Boolean;
        FDim10Editable: Boolean;
        IncludeInventoryEnable: Boolean;
        LotAccumulationPeriodEnable: Boolean;
        MainWaregroupVisible: Boolean;
        MaterialNewVisible: Boolean;
        MaterialVisible: Boolean;
        MaximumInventoryEnable: Boolean;
        MaximumOrderQtyEnable: Boolean;
        MinimumOrderQtyEnable: Boolean;
        OrderMultipleEnable: Boolean;
        OverflowLevelEnable: Boolean;
        ProcessChainNewVisible: Boolean;
        ProcessChainVisible: Boolean;
        PropertiesNewVisible: Boolean;
        PropertiesVisible: Boolean;
        ReorderPointEnable: Boolean;
        ReorderQtyEnable: Boolean;
        ReschedulingPeriodEnable: Boolean;
        RoutingNewVisible: Boolean;
        RoutingVisible: Boolean;
        SafetyLeadTimeEnable: Boolean;
        SafetyStockQtyEnable: Boolean;
        TimeBucketEnable: Boolean;
        AverageCostACY: Decimal;
        AverageCostLCY: Decimal;
        CreateNewTxt: Label 'Create New...';
        ViewExistingTxt: Label 'View Existing Prices and Discounts...';
        PurchPriceListsText: Text;
        SalesPriceListsText: Text;
        DimCaption: array[10] of Text[30];

    trigger OnOpenPage()
    var
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
    begin
        // [licensing]
        CheckLicence();

        MainWaregroupVisible := BETFNFashionCheckMgt.GetMainWaregroupFieldVisibility(Page::"BET FN Model Card");
        DivisionVisible := BETFNFashionCheckMgt.GetDivisionFieldVisibility(Page::"BET FN Model Card");
    end;

    procedure EnablePlanningControls()
    var
        PlanningParameters: Record "Planning Parameters";
        DampenerPeriodEnabled: Boolean;
        DampenerQtyEnabled: Boolean;
        IncludeInventoryEnabled: Boolean;
        LotAccumulationPeriodEnabled: Boolean;
        MaximumInventoryEnabled: Boolean;
        MaximumOrderQtyEnabled: Boolean;
        MinimumOrderQtyEnabled: Boolean;
        OrderMultipleEnabled: Boolean;
        OverflowLevelEnabled: Boolean;
        ReorderPointEnabled: Boolean;
        ReorderQtyEnabled: Boolean;
        ReschedulingPeriodEnabled: Boolean;
        SafetyLeadTimeEnabled: Boolean;
        SafetyStockQtyEnabled: Boolean;
        TimeBucketEnabled: Boolean;
    begin
        PlanningParameters."Reordering Policy" := Rec."Reordering Policy";
        PlanningParameters."Include Inventory" := Rec."Include Inventory";
        PlanningParameters."Time Bucket Enabled" := TimeBucketEnabled;
        PlanningParameters."Safety Lead Time Enabled" := SafetyLeadTimeEnabled;
        PlanningParameters."Safety Stock Qty Enabled" := SafetyStockQtyEnabled;
        PlanningParameters."Reorder Point Enabled" := ReorderPointEnabled;
        PlanningParameters."Reorder Quantity Enabled" := ReorderQtyEnabled;
        PlanningParameters."Maximum Inventory Enabled" := MaximumInventoryEnabled;
        PlanningParameters."Minimum Order Qty Enabled" := MinimumOrderQtyEnabled;
        PlanningParameters."Maximum Order Qty Enabled" := MaximumOrderQtyEnabled;
        PlanningParameters."Order Multiple Enabled" := OrderMultipleEnabled;
        PlanningParameters."Include Inventory Enabled" := IncludeInventoryEnabled;
        PlanningParameters."Rescheduling Period Enabled" := ReschedulingPeriodEnabled;
        PlanningParameters."Lot Accum. Period Enabled" := LotAccumulationPeriodEnabled;
        PlanningParameters."Dampener Period Enabled" := DampenerPeriodEnabled;
        PlanningParameters."Dampener Quantity Enabled" := DampenerQtyEnabled;
        PlanningParameters."Overflow Level Enabled" := OverflowLevelEnabled;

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
        BETFNFashionDefaultDim: Record "BET FN Fashion Default Dim";
        DimEdit: array[10] of Boolean;
    begin
        BETFNFashionDefaultDim.FashDimCaptions(DimCaption); //BEDAV FD 31.01.17 über CaptionClass des Tabellenfelds
        BETFNFashionDefaultDim.FashDimNeedInput(Database::"Item Category", Rec."Item Category Code", DimEdit);

        FDim1Editable := DimEdit[1];
        FDim2Editable := DimEdit[2];
        FDim3Editable := DimEdit[3];
        FDim4Editable := DimEdit[4];
        FDim5Editable := DimEdit[5];
        FDim6Editable := DimEdit[6];
        FDim7Editable := DimEdit[7];
        FDim8Editable := DimEdit[8];
        FDim9Editable := DimEdit[9];
        FDim10Editable := DimEdit[10];
    end;

    procedure SetActionsVisible(Item: Record Item)
    var
        BETFNAdmeasProdDvlpmt: Record "BET FN Admeas Prod Dvlpmt";
        BETFNAdmeasurementScale: Record "BET FN Admeasurement Scale";
        BETFNCalculationHeader: Record "BET FN Calculation Header";
        BETFNColourPosition: Record "BET FN Colour Position";
        BETFNColourPositionMatrix: Record "BET FN Colour Position Matrix";
        BETFNModelProperty: Record "BET FN Model Property";
        BETFNProcessChainHeader: Record "BET FN Process Chain Header";
        BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
        RecRef: RecordRef;
    begin
        // [fashion-documents]..
        RecRef.GetTable(Rec);
        if BETFNFashionDocumentMgt.HasDocument(RecRef) then begin
            ExtDocsNewVisible := false;
            ExtDocsVisible := true;
        end else begin
            ExtDocsNewVisible := true;
            ExtDocsVisible := false;
        end;
        // ..[fashion-documents]

        // Lieferkette/Prozesskette
        BETFNProcessChainHeader.Reset();
        BETFNProcessChainHeader.SetCurrentKey("Item No.");
        BETFNProcessChainHeader.SetRange("Item No.", Rec."No.");
        if BETFNProcessChainHeader.IsEmpty() then begin
            ProcessChainNewVisible := true;
            ProcessChainVisible := false;
        end else begin
            ProcessChainNewVisible := false;
            ProcessChainVisible := true;
        end;

        // Eigenschaften
        BETFNModelProperty.Reset();
        BETFNModelProperty.SetCurrentKey("Item No.", "Line No.");
        BETFNModelProperty.SetRange("Item No.", Item."No.");
        if BETFNModelProperty.IsEmpty() then begin
            PropertiesNewVisible := true;
            PropertiesVisible := false;
        end else begin
            PropertiesNewVisible := false;
            PropertiesVisible := true;
        end;

        // Material
        if Item."BET FN Main Material" = '' then begin
            MaterialNewVisible := true;
            MaterialVisible := false;
        end else begin
            MaterialNewVisible := false;
            MaterialVisible := true;
        end;

        // Farbpositionen
        BETFNColourPosition.Reset();
        BETFNColourPosition.SetCurrentKey("Item No.", "Colour Position");
        BETFNColourPosition.SetRange("Item No.", Item."No.");
        if BETFNColourPosition.IsEmpty() then begin
            ColourPosNewVisible := true;
            ColourPosVisible := false;
        end else begin
            ColourPosNewVisible := false;
            ColourPosVisible := true;
        end;

        // Farbmatrix
        BETFNColourPositionMatrix.Reset();
        BETFNColourPositionMatrix.SetCurrentKey("Item No.", Colour, "Line No.");
        BETFNColourPositionMatrix.SetRange("Item No.", Item."No.");
        if BETFNColourPositionMatrix.IsEmpty() then begin
            ColourMatrixNewVisible := true;
            ColourMatrixVisible := false;
        end else begin
            ColourMatrixNewVisible := false;
            ColourMatrixVisible := true;
        end;

        // Entwurf Maßtabelle
        BETFNAdmeasurementScale.Reset();
        BETFNAdmeasurementScale.SetRange("Item No.", Item."No.");
        if BETFNAdmeasurementScale.IsEmpty() then begin
            AdmScaleDesignNewVisible := true;
            AdmScaleDesignVisible := false;
        end else begin
            AdmScaleDesignNewVisible := false;
            AdmScaleDesignVisible := true;
        end;

        // Produktüberwachung Maßtabelle
        BETFNAdmeasProdDvlpmt.Reset();
        BETFNAdmeasProdDvlpmt.SetRange("Item No.", Item."No.");
        if BETFNAdmeasProdDvlpmt.IsEmpty() then begin
            AdmScaleMonitoringNewVisible := true;
            AdmScaleMonitoringVisible := false;
        end else begin
            AdmScaleMonitoringNewVisible := false;
            AdmScaleMonitoringVisible := true;
        end;

        // Kalkulation
        BETFNCalculationHeader.Reset();
        BETFNCalculationHeader.SetRange("Item No.", Item."No.");
        if BETFNCalculationHeader.IsEmpty() then begin
            CalcNewVisible := true;
            CalcVisible := false;
        end else begin
            CalcNewVisible := false;
            CalcVisible := true;
        end;

        // Arbeitsplan
        if Item."Routing No." = '' then begin
            RoutingNewVisible := true;
            RoutingVisible := false;
        end else begin
            RoutingNewVisible := false;
            RoutingVisible := true;
        end;

        // Stückliste
        if Item."Production BOM No." = '' then begin
            BOMNewVisible := true;
            BOMVisible := false;
        end else begin
            BOMNewVisible := false;
            BOMVisible := true;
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
        AmountType: Enum "Price Amount Type";
        AssetType: Enum "Price Asset Type";
    begin
        PriceAssetList.Add(AssetType::Item, Rec."No.");
        PriceUXManagement.SetPriceListLineFilters(PriceListLine, PriceAssetList, PriceType, AmountType::Any);
        if PriceListLine.IsEmpty() then
            exit(CreateNewTxt);
        exit(ViewExistingTxt);
    end;

    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;
}

