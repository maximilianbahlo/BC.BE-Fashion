/// <summary>
/// [fn-core]
/// Modules: [scancheck] [restacking] [price-management] [core-data-creation] [inventory-valuation]
/// </summary>
table 5079200 "BET FN Fashion Setup"
{
    Caption = 'BE-terna Fashion Setup';
    DataCaptionFields = "Key";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    LookupPageId = "BET FN Fashion Setup";
    Permissions = tabledata "BET FN Fashion Setup" = r,
        tabledata "G/L Account" = r,
        tabledata "Inventory Setup" = rm;

    fields
    {
        field(1; "Key"; Code[10])
        {
            Caption = 'Key';
            NotBlank = true;
        }
        field(2; "Central Warehouse Whole Sale"; Code[10])
        {
            Caption = 'Central Warehouse Whole Sale';
            TableRelation = Location;
            ToolTip = 'Specifies the Location Code for the Central Warehouse (Whole Sale).';
        }
        field(3; "Central Warehouse Retail"; Code[10])
        {
            Caption = 'Central Warehouse Retail';
            TableRelation = Location;
            ToolTip = 'Specifies the Location Code for the Central Warehouse (Retail).';
        }
        field(4; "Single Ident Allowed"; Boolean)
        {
            Caption = 'Single Ident Allowed';
            ToolTip = 'Specifies if Single Idents are allowed.';
        }
        field(5; "Calculation Method"; Option)
        {
            Caption = 'Calculation Method';
            OptionCaption = 'incl. VAT,excl. VAT';
            OptionMembers = "incl. VAT","excl. VAT";
            ObsoleteState = Pending;
            ObsoleteReason = '#35781 Pending removal - field unused (will be removed in version 30.0)';
            ObsoleteTag = '28.0';
        }
        field(6; "Default Distribution Option"; Option)
        {
            Caption = 'Default Distribution Option';
            InitValue = Ranking;
            OptionCaption = 'Proposal,Packing Unit,Ranking';
            OptionMembers = Proposal,"Packing Unit",Ranking;
            ToolTip = 'Specifies the Default Distribution Option.';
        }
        field(7; "Create EAN card automaticly"; Boolean)
        {
            Caption = 'Create EAN card automatically';
            InitValue = true;
            ToolTip = 'Specifies if EAN-codes will be automatically created.';
            ObsoleteState = Removed;
            ObsoleteReason = '#38558 replaced by Create GTIN automatically. Move to the new field immedialely.';
            ObsoleteTag = '26.3';
        }
        field(87; "Create GTIN automatically"; Boolean)
        {
            Caption = 'Create EAN card automatically';
            InitValue = true;
            ToolTip = 'Specifies if GTIN Codes will be automatically created.';
        }
        field(8; "Tracking Code Group Ident"; Code[20])
        {
            Caption = 'Tracking Code Group Ident';
            TableRelation = "Item Tracking Code";
            ToolTip = 'Specifies the Tracking Code Group Ident.';
        }
        field(9; "Tracking Code Single Ident"; Code[20])
        {
            Caption = 'Tracking Code Single Ident';
            TableRelation = "Item Tracking Code";
            ToolTip = 'Specifies the Tracking Code Single Ident.';
        }
        field(10; "Negativ Inventory allowed"; Boolean)
        {
            Caption = 'Negativ Inventory allowed';
            ToolTip = 'Specifies whether negative inventory is allowed for an item with item tracking (e.g. serial no. / lot no.).';
        }
        field(11; "Group Ident Nos."; Code[20])
        {
            Caption = 'Group Ident Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the Group Ident number-series.';
        }
        field(12; "Single Ident Nos."; Code[20])
        {
            Caption = 'Single Ident Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the Single Ident number-series.';
        }
        field(15; "EAN Codes"; Code[20])
        {
            Caption = 'EAN Codes';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the EAN-Codes.';
            ObsoleteState = Removed;
            ObsoleteTag = '26.3';
            ObsoleteReason = '#38558 replaced by GTIN Codes. Move to the new field immedialely.';
        }
        field(76; "GTIN Codes"; Code[20])
        {
            Caption = 'GTIN Codes';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the No. Series for GTIN Codes.';
        }
        field(16; Redistribution; Code[20])
        {
            Caption = 'Redistribution';
            TableRelation = "No. Series";
            ObsoleteState = Removed;
            ObsoleteTag = '25.0';
            ObsoleteReason = '#33434 Field will be removed, because of usage.';
            ToolTip = 'Specifies the number-series for Redistributions.';
        }
        field(17; "Label Print Job Nos."; Code[20])
        {
            Caption = 'Label Print Job Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the number-series for Printjobs.';
        }
        field(18; "Retail Price Reductions"; Code[20])
        {
            Caption = 'Retail Price Reductions';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the number-series for Retail Price Reductions.';
        }
        field(19; Distributions; Code[20])
        {
            Caption = 'Distributions';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the number-series for Distributions.';
        }
        field(21; Gratifications; Code[20])
        {
            Caption = 'Gratifications';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the number-series for Gratifications.';
        }
        field(22; Stocktakings; Code[20])
        {
            Caption = 'Stocktakings';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the number-series for Stocktakings.';
        }
        field(23; Allocations; Code[20])
        {
            Caption = 'Allocations';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the number-series for Picking Proposals.';
        }
        field(25; "Receipt Book"; Code[20])
        {
            Caption = 'Receipt Book';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the number-series for Receipt Books.';
        }
        field(26; "Sales Order Corrections"; Code[20])
        {
            Caption = 'Sales Order CorRections';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the number-series for Sales Order CorRections.';
        }
        field(27; "Sales Distribution"; Code[20])
        {
            Caption = 'Sales Distribution';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the number-series for Sales Distributions.';
        }
        field(28; "Stocktaking Bin Check"; Code[20])
        {
            Caption = 'Stocktaking Bin Check';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the number-series for Stocktaking Bin Check.';
        }
        field(29; Productplanning; Code[20])
        {
            Caption = 'Productplanning';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the number-series for Productplanning.';
        }
        field(30; "Consignment Invoices"; Code[20])
        {
            Caption = 'Consignment Invoices';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the number-series for consignment Invoices.';
        }
        field(31; "Whole Sale Price List"; Code[20])
        {
            Caption = 'Whole Sale Price List';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the number-series for Whole Sale Price Lists.';
        }
        field(33; Replenishments; Code[20])
        {
            Caption = 'Replenishments';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the number-series for Replenishments.';
        }
        field(34; "Posted Sales Order Corrections"; Code[20])
        {
            Caption = 'Posted Sales Order CorRections';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the number-series for Posted Sales Order CorRections.';
        }
        field(35; "Default Return Location"; Code[10])
        {
            Caption = 'Default Return Location';
            TableRelation = Location;
            ToolTip = 'Specifies the Default Return Location Code. It is overwritten in sales return lines if an alternative setup is specified for the return reason.';
        }
        field(36; "Post direct Transfer with FN"; Boolean)
        {

            Caption = 'Post direct Transfer with FN';
            InitValue = false;
            ToolTip = 'Specifies if direct transfers are posted using BE-terna Fashion posting methods.';
        }
        field(40; FDim1; Code[20])
        {
            Caption = 'Fashion Dimension 1 Code';
            TableRelation = "BET FN Fashion Dimensions";
            ToolTip = 'Specifies the Fashion Dimension 1.';
            trigger OnValidate()
            begin
                BETFNFashionDimensionMgt.CheckFashionDimensionAssignedToFashionSetup(Rec);
                BETFNFashionDimensionMgt.CheckFashionDimensionChangeInFashionSetup(FieldNo(FDim1), FDim1, xRec.FDim1);
            end;
        }
        field(41; FDim2; Code[20])
        {
            Caption = 'Fashion Dimension 2 Code';
            TableRelation = "BET FN Fashion Dimensions";
            ToolTip = 'Specifies the Fashion Dimension 2.';
            trigger OnValidate()
            begin
                BETFNFashionDimensionMgt.CheckFashionDimensionAssignedToFashionSetup(Rec);
                BETFNFashionDimensionMgt.CheckFashionDimensionChangeInFashionSetup(FieldNo(FDim2), FDim2, xRec.FDim2);
            end;
        }
        field(42; FDim3; Code[20])
        {
            Caption = 'Fashion Dimension 3 Code';
            TableRelation = "BET FN Fashion Dimensions";
            ToolTip = 'Specifies the Fashion Dimension 3.';
            trigger OnValidate()
            begin
                BETFNFashionDimensionMgt.CheckFashionDimensionAssignedToFashionSetup(Rec);
                BETFNFashionDimensionMgt.CheckFashionDimensionChangeInFashionSetup(FieldNo(FDim3), FDim3, xRec.FDim3);
            end;
        }
        field(44; FDim4; Code[20])
        {
            Caption = 'Fashion Dimension 4 Code';
            TableRelation = "BET FN Fashion Dimensions";
            ToolTip = 'Specifies the Fashion Dimension 4.';
            trigger OnValidate()
            begin
                BETFNFashionDimensionMgt.CheckFashionDimensionAssignedToFashionSetup(Rec);
                BETFNFashionDimensionMgt.CheckFashionDimensionChangeInFashionSetup(FieldNo(FDim4), FDim4, xRec.FDim4);
            end;
        }
        field(45; FDim5; Code[20])
        {
            Caption = 'Fashion Dimension 5 Code';
            TableRelation = "BET FN Fashion Dimensions";
            ToolTip = 'Specifies the Fashion Dimension 5.';
            trigger OnValidate()
            begin
                BETFNFashionDimensionMgt.CheckFashionDimensionAssignedToFashionSetup(Rec);
                BETFNFashionDimensionMgt.CheckFashionDimensionChangeInFashionSetup(FieldNo(FDim5), FDim5, xRec.FDim5);
            end;
        }
        field(46; FDim6; Code[20])
        {
            Caption = 'Fashion Dimension 6 Code';
            TableRelation = "BET FN Fashion Dimensions";
            ToolTip = 'Specifies the Fashion Dimension 6.';
            trigger OnValidate()
            begin
                BETFNFashionDimensionMgt.CheckFashionDimensionAssignedToFashionSetup(Rec);
                BETFNFashionDimensionMgt.CheckFashionDimensionChangeInFashionSetup(FieldNo(FDim6), FDim6, xRec.FDim6);
            end;
        }
        field(47; FDim7; Code[20])
        {
            Caption = 'Fashion Dimension 7 Code';
            TableRelation = "BET FN Fashion Dimensions";
            ToolTip = 'Specifies the Fashion Dimension 7.';
            trigger OnValidate()
            begin
                BETFNFashionDimensionMgt.CheckFashionDimensionAssignedToFashionSetup(Rec);
                BETFNFashionDimensionMgt.CheckFashionDimensionChangeInFashionSetup(FieldNo(FDim7), FDim7, xRec.FDim7);
            end;
        }
        field(48; FDim8; Code[20])
        {
            Caption = 'Fashion Dimension 8 Code';
            TableRelation = "BET FN Fashion Dimensions";
            ToolTip = 'Specifies the Fashion Dimension 8.';
            trigger OnValidate()
            begin
                BETFNFashionDimensionMgt.CheckFashionDimensionAssignedToFashionSetup(Rec);
                BETFNFashionDimensionMgt.CheckFashionDimensionChangeInFashionSetup(FieldNo(FDim8), FDim8, xRec.FDim8);
            end;
        }
        field(49; FDim9; Code[20])
        {
            Caption = 'Fashion Dimension 9 Code';
            TableRelation = "BET FN Fashion Dimensions";
            ToolTip = 'Specifies the Fashion Dimension 9.';
            trigger OnValidate()
            begin
                BETFNFashionDimensionMgt.CheckFashionDimensionAssignedToFashionSetup(Rec);
                BETFNFashionDimensionMgt.CheckFashionDimensionChangeInFashionSetup(FieldNo(FDim9), FDim9, xRec.FDim9);
            end;
        }
        field(50; FDim10; Code[20])
        {
            Caption = 'Fashion Dimension 10 Code';
            TableRelation = "BET FN Fashion Dimensions";
            ToolTip = 'Specifies the Fashion Dimension 10.';
            trigger OnValidate()
            begin
                BETFNFashionDimensionMgt.CheckFashionDimensionAssignedToFashionSetup(Rec);
                BETFNFashionDimensionMgt.CheckFashionDimensionChangeInFashionSetup(FieldNo(FDim10), FDim10, xRec.FDim10);
            end;
        }
        field(61; "Division used"; Boolean)
        {
            Caption = 'Division used';
            InitValue = false;
            ToolTip = 'Specifies if divisions are used in the master data.';
        }
        field(62; "Main Waregroups used"; Boolean)
        {
            Caption = 'Main Waregroups used';
            InitValue = false;
            ToolTip = 'Specifies if Main Waregroups are used in the master data.';
        }
        field(63; "Brands used"; Boolean)
        {
            Caption = 'Brands used';
            ToolTip = 'Specifies if brands are used in the master data.';
        }
        field(65; "Use Calendar for Purchase"; Boolean)
        {
            ObsoleteState = Removed;
            ObsoleteReason = '#37944 Removed - No functionality behind field';
            ObsoleteTag = '26.0';
            Caption = 'Use Calendar for Purchase';
            ToolTip = 'Specifies if Calendar is used for Purchase.';
        }
        field(66; "Use Calendar for Sale"; Boolean)
        {
            Caption = 'Use Calendar for Sale';
            ToolTip = 'If this value is not set Promised Delivery Date, Requested Delivery Date and Shipment Date on the sales line are not calculated based on another. When entering Promised Delivery Date on the Sales Header, Shipment Date is filled with the same value.';
            InitValue = true;
        }
        field(68; "Save Lot-No.-Info-Record"; Boolean)
        {
            Caption = 'Save Lot-No.-Info-Record';
            ToolTip = 'Specifies "Save Lot-No.-Info-Record".';
            ObsoleteState = Pending;
            ObsoleteReason = '#35011 Pending removal - deprecated field (will be removed in version 30.5)';
            ObsoleteTag = '27.5';
        }
        field(69; "Save Serial-No.-Info-Record"; Boolean)
        {
            Caption = 'Save Serial-No.-Info-Record';
            ToolTip = 'Specifies "Save Serial-No.-Info-Record".';
            ObsoleteState = Pending;
            ObsoleteReason = '#35011 Pending removal - deprecated field (will be removed in version 30.5)';
            ObsoleteTag = '27.5';
        }
        field(70; "Purch. Invoice updates Receipt"; Boolean)
        {
            Caption = 'Purch. Invoice updates Receipt';
            ObsoleteState = Pending;
            ObsoleteReason = '#35781 Pending removal - field unused (will be removed in version 30.0)';
            ObsoleteTag = '28.0';
        }
        field(71; "Printjob One Piece One Line"; Boolean)
        {
            Caption = 'Printjob One Piece One Line';
            ToolTip = 'Specifies the Printjob One Piece One Line.';
            ObsoleteState = Pending;
            ObsoleteReason = '#35781 Pending removal - field unused (will be removed in version 30.0)';
            ObsoleteTag = '28.0';
        }
        field(75; "Retail Price Group"; Code[10])
        {
            Caption = 'Retail Price Group';
            TableRelation = "Customer Price Group";
            ToolTip = 'Specifies the Retail Customer Price Group.';
        }
        field(77; "Item Creation Season Change"; Boolean)
        {
            Caption = 'Item Creation Season Change';
            ObsoleteState = Pending;
            ObsoleteReason = '#35781 Pending removal - field unused (will be removed in version 30.0)';
            ObsoleteTag = '28.0';
        }
        field(78; "Filter empty lines (Purchase)"; Boolean)
        {
            Caption = 'Filter empty lines (Purchase)';
            ToolTip = 'Specifies if purchase order lines with Qty. to Receive = 0 are excluded when posting receipts only (without invoice). If the document contains text/comment lines (Type = blank), those lines are preserved and the zero-quantity filter is not applied in the same way.';
        }
        field(14; "Img Attachment Type (Purchase)"; Code[10])
        {
            Caption = 'Img Attachment Type (Purchase)';
            TableRelation = "BET FN Fashion Doc Typ Assgd"."Attachment Type" where("Source Table" = const(Database::"Purchase Line"));
            ToolTip = 'Specifies the attachment type for external documents that is beeing used when taking a picture based on a purchase document.';
        }
        field(20; "Img Attachment Type (Sales)"; Code[10])
        {
            Caption = 'Img Attachment Type (Sales)';
            TableRelation = "BET FN Fashion Doc Typ Assgd"."Attachment Type" where("Source Table" = const(Database::"Sales Line"));
            ToolTip = 'Specifies the attachment type for external documents that is beeing used when taking a picture based on a sales document.';
        }
        field(79; "Filter empty lines (Sales)"; Boolean)
        {
            Caption = 'Filter empty lines (Sales)';
            ToolTip = 'Specifies if sales order lines with Qty. to Ship = 0 are excluded when posting shipments only (without invoice). If the order contains text/comment lines, those lines are kept and the filter is not applied.';
        }
        field(80; "Complete Whse. Receipts"; Boolean)
        {
            Caption = 'Complete Whse. Receipts';
            ToolTip = 'Specifies if partly delivered Warehouse Receipts are deleted.';
        }
        field(81; "Complete Whse. Shipment"; Boolean)
        {
            Caption = 'Complete Whse. Shipment';
            ToolTip = 'Specifies if partly delivered Warehouse Shipments are deleted.';
        }
        field(82; "Sales Preorder Order Type"; Code[10])
        {
            Caption = 'Sales Preorder Order Type';
            TableRelation = "BET FN Order Type".Code where(Type = const(Sale));
            ToolTip = 'Specifies the Sales Preorder Order Type.';
            trigger OnValidate()
            begin
                if ("Sales Preorder Order Type" <> '') and ("Sales Preorder Order Type" = "Sales Reorder Order Type") then
                    Error(XMustNotBeLikeYErr, FieldCaption("Sales Preorder Order Type"), FieldCaption("Sales Reorder Order Type"));
            end;
        }
        field(83; "Sales Reorder Order Type"; Code[10])
        {
            Caption = 'Sales Reorder Order Type';
            TableRelation = "BET FN Order Type".Code where(Type = const(Sale));
            ToolTip = 'Specifies the Sales Reorder Order Type.';
            trigger OnValidate()
            begin
                if ("Sales Reorder Order Type" <> '') and ("Sales Reorder Order Type" = "Sales Preorder Order Type") then
                    Error(XMustNotBeLikeYErr, FieldCaption("Sales Reorder Order Type"), FieldCaption("Sales Preorder Order Type"));
            end;
        }
        field(84; "Purch. Preorder Order Type"; Code[10])
        {
            Caption = 'Purch. Preorder Order Type';
            TableRelation = "BET FN Order Type".Code where(Type = const(Purchase));
            ToolTip = 'Specifies the Order Type (variable) that is automatically stored in the purchase order and checked against in certain pre-order processes (e.g., intercompany, EDI INORDRSP).';
            trigger OnValidate()
            begin
                if ("Purch. Preorder Order Type" <> '') and ("Purch. Preorder Order Type" = "Purch. Reorder Order Type") then
                    Error(XMustNotBeLikeYErr, FieldCaption("Purch. Preorder Order Type"), FieldCaption("Purch. Reorder Order Type"));
            end;
        }
        field(85; "Purch. Reorder Order Type"; Code[10])
        {
            Caption = 'Purch. Reorder Order Type';
            TableRelation = "BET FN Order Type".Code where(Type = const(Purchase));
            ToolTip = 'Specifies the Purch. Reorder Order Type.';
            trigger OnValidate()
            begin
                if ("Purch. Reorder Order Type" <> '') and ("Purch. Reorder Order Type" = "Purch. Preorder Order Type") then
                    Error(XMustNotBeLikeYErr, FieldCaption("Purch. Reorder Order Type"), FieldCaption("Purch. Preorder Order Type"));
            end;
        }
        field(86; "Sales Price per Shipment Date"; Boolean)
        {
            Caption = 'Sales Price per Shipment Date';
            ToolTip = 'Specifies if the Sales Price in Sales Orders is calculated by using the Shipment Date of the current Sales Line.';
        }
        field(89; "Cumulative Availability"; Boolean)
        {
            Caption = 'Cumulative Availability';
            ToolTip = 'Specifies if the availability calculation is cumulative.';
        }
        field(90; Packages; Code[20])
        {
            Caption = 'Packages';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the number-series for Packages.';
        }
        field(91; "Complete Transfer Order"; Boolean)
        {
            Caption = 'Complete Transfer Order';
            ToolTip = 'Specifies if partly transfered orders are deleted.';
        }
        field(92; "Use Colour Seasons"; Boolean)
        {
            Caption = 'Use Colour Seasons';
            ToolTip = 'Specifies if Colour Seasons are used in the master data.';
        }
        field(94; "NOS Proposal"; Code[20])
        {
            Caption = 'NOS Proposal';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the number-series for NOS Proposals.';
        }
        field(95; Bundle; Code[20])
        {
            Caption = 'Bundles';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the number-series for Bundles.';
        }
        field(96; Advices; Code[20])
        {
            Caption = 'Advices';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the number-series for Advices.';

        }
        field(98; "Disable Reservation"; Boolean)
        {
            Caption = 'Disable Reservation';
            ToolTip = 'Specifies if Reservation is disabled.';
            ObsoleteState = Removed;
            ObsoleteReason = '#18447 Pending removal - field will be removed in the future.';
            ObsoleteTag = '25.1';
        }
        field(99; "Non Gross Sales Price necess."; Boolean)
        {
            Caption = 'Non Gross Sales Price necess.';
            ToolTip = 'Specifies if a Gross Sales Price is not necessary.';
        }
        field(100; "Shop Class Sales Period"; DateFormula)
        {
            Caption = 'Shop Class Sales Period';
            ToolTip = 'Specifies the Shop Class Sales Period.';
        }
        field(101; "Calculation Type Shop Class"; Option)
        {
            Caption = 'Calculation Type Shop Class';
            OptionCaption = 'Share of Branches %,Turnover Distribution %';
            OptionMembers = "Share of Branches %","Turnover Distribution %";
            ToolTip = 'Specifies the Calculation Type Shop Class.';
        }
        field(102; "Default Sanction Account"; Code[20])
        {
            Caption = 'Default Sanction Acount';
            TableRelation = "G/L Account" where("Direct Posting" = const(true));
            ObsoleteState = Removed;
            ObsoleteReason = 'Removed';
            ObsoleteTag = '23.0';
        }
        field(103; "Sanction Nos."; Code[20])
        {
            Caption = 'Sanction Nos.';
            TableRelation = "No. Series";
            ObsoleteState = Removed;
            ObsoleteReason = 'Removed';
            ObsoleteTag = '23.0';
        }
        field(104; "Sanction Templ. Nos."; Code[20])
        {
            Caption = 'Sanction Templ. Nos.';
            TableRelation = "No. Series";
            ObsoleteState = Removed;
            ObsoleteReason = 'Removed';
            ObsoleteTag = '23.0';
        }
        field(105; "Default Reduction Level"; Option)
        {
            Caption = 'Default Reduction Level';
            InitValue = "Item Colour";
            OptionCaption = 'Item,Item Colour';
            OptionMembers = Item,"Item Colour";
            ToolTip = 'Specifies the Default Reduction Level.';
        }
        field(106; "Matrix View for non editable"; Code[10])
        {
            Caption = 'Matrixview for non editable';
            ToolTip = 'Specifies if the Matrix View is not editable.';
        }
        field(107; "Posted Advice Nos."; Code[20])
        {
            Caption = 'Posted Advice Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the number-series for Posted Advices.';
        }
        field(108; "Dif. AdviceGenB. Posting Group"; Code[20])
        {
            Caption = 'Dif. Advice GenBus. Posting Group';
            TableRelation = "Gen. Business Posting Group";
            ToolTip = 'Specifies the General Business Posting Group that is used for posting differences from advices.';
        }
        field(109; "Dif. Advice Reason Code"; Code[10])
        {
            Caption = 'Dif. Advice Dif. Advice Reason Code';
            TableRelation = "Reason Code";
            ToolTip = 'Specifies the Reason Code that is used for posting differences from advices.';
        }
        field(110; "Finish Advice automatically"; Boolean)
        {
            Caption = 'Finish Advice automatically';
            ToolTip = 'Specifies if advices will be finished automatically.';
        }
        field(111; "Advice Qty.Diff.Type"; Option)
        {
            Caption = 'Adivce Qty.Diff.Type';
            OptionCaption = 'Pos./Neg. Adj.,Purchase';
            OptionMembers = "Pos./Neg. Adj.",Purchase;
            ToolTip = 'Specifies how differences from advices should be posted.';
        }
        field(112; "Washing Symbols licensed"; Boolean)
        {
            Caption = 'Washing Symbols licensed';
            ToolTip = 'Washing Labels need to be licensed with GINETEX. This field is used to track the license.';
        }
        field(122; "Delete Printjobs"; DateFormula)
        {
            Caption = 'Delete Printjobs';
            ToolTip = 'Specifies if old printjobs should be deleted.';
        }
        field(124; "Delete Picking Proposals"; DateFormula)
        {
            Caption = 'Delete Picking Proposals';
            ToolTip = 'Specifies if old Picking Proposals should be deleted.';
        }
        field(125; "Delete Session Events"; DateFormula)
        {
            Caption = 'Delete Session Events';
            ToolTip = 'Specifies if old Session Events should be deleted.';
            ObsoleteState = Pending;
            ObsoleteReason = '#35781 Pending removal - field unused (will be removed in version 30.0)';
            ObsoleteTag = '28.0';
        }
        field(126; "Delete EDI Event Journals"; DateFormula)
        {
            Caption = 'Delete EDI Event Journals';
            ToolTip = 'Specifies if old EDI Event Journals should be deleted.';
        }
        field(130; "Freight List Nos."; Code[20])
        {
            Caption = 'Freight List Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the number-series for Freight Lists.';
        }
        field(131; "Registered Freight List Nos."; Code[20])
        {
            Caption = 'Registered Freight List Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the number-series for Registered Freight Lists.';
        }
        field(132; "Skip update address on Sls Inv"; Boolean)
        {
            Caption = 'Skip update address info on sales invoice';
            ToolTip = 'Specifies if updating the address info on sales invoice from sales shipment header should be skipped. Activate this switch if Sell-to Customer and Bill-to Customer are different.';
        }
        field(140; "Package Scan Nos."; Code[20])
        {
            Caption = 'Package Scans';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the number-series for Package Scans.';
        }
        field(300; "Current Purchase Season"; Code[10])
        {
            Caption = 'Current Purchase Season';
            TableRelation = "BET FN Season";
            ToolTip = 'Specifies the Current Purchase Season.';
        }
        field(301; "Current Sales Season"; Code[10])
        {
            Caption = 'Current Sales Season';
            TableRelation = "BET FN Season";
            ToolTip = 'Specifies the Current Sales Season.';
        }
        field(302; "Check Current Sales Season"; Boolean)
        {
            Caption = 'Check Current Sales Season';
            ToolTip = 'Specifies the Check Current Sales Season.';
        }
        field(303; "Skip Stock Value Entries"; Boolean)
        {
            Caption = 'Skip Stock Value Entries';
            ToolTip = 'Specifies if the creation of stock value entries should be skipped for the posting of price mgt documents and item ledger entries.';
        }
        field(308; "Current Season Of Evaluation"; Code[10])
        {
            Caption = 'Current Season Of Evaluation';
            TableRelation = "BET FN Season";
            ToolTip = 'Specifies the Current Season Of Evaluation.';
            ObsoleteState = Pending;
            ObsoleteReason = '#35781 Pending removal - field unused (will be removed in version 30.0)';
            ObsoleteTag = '28.0';
        }
        field(330; "PostWithemptGen.Bus.PosGr.allo"; Boolean)
        {
            InitValue = true;
            Caption = 'Posting with empty Gen. Bus. Posting Gr. allowed';
            ToolTip = 'Specifies if posting with an empty General Business Posting Group is allowed.';
        }
        field(352; "Item Numbering"; Option)
        {
            Caption = 'Item Numbering';
            OptionCaption = 'Item,Item Category';
            OptionMembers = Item,"Item Category";
            ObsoleteState = Removed;
            ObsoleteReason = '#18466 Pending removal - field is no longer used.';
            ObsoleteTag = '21.1';
        }
        field(395; "Letter of Credits"; Code[20])
        {
            Caption = 'Letter of Credits';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the value of the Letter of Credits field.';
        }
        field(405; "Default Colour"; Code[35])
        {
            Caption = 'Default Colour';
            TableRelation = "BET FN Colour";
            ToolTip = 'Specifies the default Colour Code.';
        }
        field(550; "EDI EAN Items allowed"; Boolean)
        {
            Caption = 'EDI EAN Items allowed';
            ObsoleteState = Removed;
            ObsoleteReason = 'Removed';
            ObsoleteTag = '23.0';
        }
        field(600; "Process Chain Nos."; Code[20])
        {
            Caption = 'Process Chain Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the number-series for Process Chains.';
            ObsoleteState = Removed;
            ObsoleteReason = '#37157 Removed - Moved to process Chain';
            ObsoleteTag = '26.1';
        }
        field(613; "Delivery Distribution Nos."; Code[20])
        {
            Caption = 'Order Split Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the number-series for Delivery Distributions.';
        }
        field(700; "Test E-Mail Address"; Text[80])
        {
            Caption = 'Test E-Mail Address';
            ToolTip = 'Specifies the E-Mail Address that is used for testing.';
        }
        field(800; "Use Vendor Colour as Internal"; Boolean)
        {
            Caption = 'Use Vendor Colour as Internal';
            ToolTip = 'Specifies if Vendor Colours are used as internal colours.';
        }
        field(801; "Source for Colour Description"; Option)
        {
            Caption = 'Source for Colour Description';
            OptionCaption = 'Internal Colour,Vendor Colour,Statistic Colour';
            OptionMembers = "Internal Colour","Vendor Colour","Statistic Colour";
            ToolTip = 'Specifies the Source for the Colour Description.';
        }
        field(13; "Company Start ID No. Series"; Code[5])
        {
            Caption = 'Company Start ID No. Series';
            ObsoleteState = Pending;
            ObsoleteReason = 'v20 #18884 field unused';
        }
        field(802; "Show Startup Message"; Enum "BET FN Startup Message")
        {
            Caption = 'Show Startup Message';
            ToolTip = 'Specifies whether to show a system message at startup like "This is the TEST database.".';
        }
        field(5079400; "Reduction realized by transfer"; Boolean)
        {
            Caption = 'Reduction realized by transfer';
            ToolTip = 'Specifies if reductions are realized by posted transfer orders.';
        }
        field(5079401; "Posted Retail Price Reductions"; Code[20])
        {
            Caption = 'Posted Retail Price Reductions';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the number-series for Posted Retail Price Reductions.';
        }
        field(5079402; "Logistic Corr. Nos."; Code[20])
        {
            Caption = 'Logistic Corr. Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the number-series for Logistic CorRections.';
        }
        field(5079403; "Logistic Corr. PostingGroup"; Code[20])
        {
            Caption = 'Logistic Corr. PostingGroup';
            TableRelation = "Gen. Business Posting Group";
            ToolTip = 'Specifies the Posting Group for Logistic CorRections.';
        }
        field(5079404; "Logistic Corr. Reason Code"; Code[10])
        {
            Caption = 'Logistic Corr. Reason Code';
            TableRelation = "Reason Code";
            ToolTip = 'Specifies the Reason Code for Logistic CorRections.';
        }
        field(5079405; "Posted Logistic Corr. Nos."; Code[20])
        {
            Caption = 'Posted Logistic Corr. Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the number-series for Posted Logistic CorRections.';
        }
        field(5079406; "Manage FN Dim on Item Category"; Boolean)
        {
            Caption = 'Manage Fashion Dimension on Item Category';
            ToolTip = 'Specifies whether Fashion Dimensions are managed through Item Categories. If you turn this off, existing "Allowed Fashion Dimensions" assignments on Item Categories are removed after confirmation.';
            trigger OnValidate()
            var
                BETFNFashionDimensionMgt: Codeunit "BET FN Fashion Dimension Mgt.";
            begin
                if "Manage FN Dim on Item Category" then
                    TestField("Use Item Category", true);

                BETFNFashionDimensionMgt.CheckManageFashionDimensionsOnItemCategory("Manage FN Dim on Item Category");
            end;
        }
        field(5232710; "Order Proposal Nos."; Code[20])
        {
            Caption = 'Order Proposal Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the number-series for Order Proposals.';
        }
        field(5232711; "Posted Gratifications"; Code[20])
        {
            Caption = 'Posted Gratifications';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the number-series for Posted Gratifications.';
        }
        field(5232712; "Assembly Order with Produc.Bom"; Boolean)
        {
            Caption = 'Assembly Order with Produc.Bom';
            ToolTip = 'Specifies if Assembly Order is used with Production Bom.';
        }
        field(5232713; "Noti.LinkAddress Legal Details"; Text[100])
        {
            Caption = 'Notification Link Address Legal Details';
            ToolTip = 'Specifies the Notification Link-Address for Legal Details.';
        }
        field(5232714; "Use Item No. 2 in Reports"; Boolean)
        {
            Caption = 'Use Item No. 2 in Reports';
            ToolTip = 'Specifies if Item No. 2 is used instead of Item No. in Reports.';
        }
        field(5232715; "Use Phys. Inventory Query"; Boolean)
        {
            Caption = 'Use Phys. Inventory Query';
            ToolTip = 'Specifies if the calculation in Physical Inventory Documents uses the BE-terna Fashion-query. Do not use with item tracking.';
            InitValue = true;
        }
        field(5232716; "Gen. Bus. Posting Group Tr."; Code[20])
        {
            Caption = 'Gen. Bus. Posting Group Tr.';
            TableRelation = "Gen. Business Posting Group";
            ToolTip = 'Specifies the General Business Posting Group for Transfers.';
        }
        field(5232717; "Gen. Bus. Posting Gr. P. Inv."; Code[20])
        {
            Caption = 'Gen. Bus. Posting Gr. P. Inv.';
            TableRelation = "Gen. Business Posting Group";
            ToolTip = 'Specifies the General Business Posting Group for Physical Inventory Documents.';
        }
        field(5232718; "Symb. Invalid Variants Matrix"; Code[3])
        {
            Caption = 'Symbols Invalid Variants Matrix';
            ToolTip = 'Specifies the symbols used for invalid item variants in the matrix.';
        }
        field(5232719; "Availability with Assembly Ord"; Boolean)
        {
            Caption = 'Availability with Assembly Ord';
            ToolTip = 'Specifies whether the availability calculation takes Assembly Orders into account';
        }
        field(5232720; "Availability with Prod.Orders"; Boolean)
        {
            Caption = 'Availability with Prod.Orders';
            ToolTip = 'Specifies whether the availability calculation takes Production Orders into account.';
        }
        field(5232721; "Availability with Trans.Order"; Boolean)
        {
            Caption = 'Availability with Transfer Order';
            ToolTip = 'Specifies whether the availability calculation takes Transfer Orders into account';
        }
        field(5407700; "Test Database"; Boolean)
        {
            Caption = 'Test Database';
            ToolTip = 'Specifies the Test Database.';
        }
        field(5407701; "Check Warehouse Employee"; Boolean)
        {
            Caption = 'Check Warehouse Employee';
            ToolTip = 'Specifies if Warehouse Employee will be checked.';
            ObsoleteState = Removed;
            ObsoleteReason = '#34646 Pending removal - Field will be removed.';
            ObsoleteTag = '25.1';
        }
        field(5407802; "Reg. Inv. Restacking Nos."; Code[20])
        {
            Caption = 'Reg. Inv. Restacking Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the number-series for Reg. Inv. Restackings.';
        }
        field(5407837; "Collective Invoice Nos."; Code[20])
        {

            Caption = 'Collective Invoice Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the number-series for Collective Invoices.';
        }
        field(5407838; "Use Order Type (Variable) Sal."; Boolean)
        {
            Caption = 'Use Order Type (Variable) (Sales)';
            ToolTip = 'Specifies if Order Type (Variable) is mandatory.';
        }
        field(5407839; "Use Order Type (Variable) Pur."; Boolean)
        {
            Caption = 'Use Order Type (Variable) (Purchase)';
            ObsoleteState = Removed;
            ObsoleteReason = '#34316 Pending removal - field will be removed in the future, because of no essential usage.';
            ObsoleteTag = '25.1';
            ToolTip = 'Specifies if Order Type (Variable) is used.';
        }
        field(5407840; "Centr. Whse. Def. Loc. In SO"; Boolean)
        {

            Caption = 'Use Central Whse. Wholesale as Def. Location in Sales Order';
            ToolTip = 'Specifies the default Location Code for Sales Orders.';
        }
        field(5407841; "Use Item Category"; Boolean)
        {

            Caption = 'Use Item Category';
            ToolTip = 'Specifies if Item Categories are used in the master data.';
            trigger OnValidate()
            begin
                if not "Use Item Category" then
                    TestField("Manage FN Dim on Item Category", false)
            end;

        }
        field(5407842; "Use FN Item Variant"; Boolean)
        {

            Caption = 'Use Fashion Item Variant';
            ToolTip = 'Specifies if the BE-terna Fashion Item Variant is used. Each item variant represents a unique combination of a size run, size and colour';
            trigger OnValidate()
            var
                InventorySetup: Record "Inventory Setup";
            begin
                InventorySetup.Get();
                if "Use FN Item Variant" <> InventorySetup."Variant Mandatory if Exists" then begin
                    if "Use FN Item Variant" then
                        InventorySetup."Variant Mandatory if Exists" := true
                    else
                        InventorySetup."Variant Mandatory if Exists" := false;
                    InventorySetup.Modify(true);
                end;
            end;
        }
        field(5407843; "Init. Whse. Qty. to Ship"; Boolean)
        {

            Caption = 'Init. Qty. to Ship with 0 in Whse. Shipment';
            ToolTip = 'Specifies if "Qty. to Ship." is initialised in warehouse shipments.';
        }
        field(5407844; "Check Sales Doc. Ret. Reason"; Boolean)
        {

            Caption = 'Check Return Reason in Sales Documents';
            ToolTip = 'Specifies if the Return Reason Codes in Sales Documents will be checked.';
        }
        field(5407845; "Check Sales Doc. Unit Price"; Boolean)
        {

            Caption = 'Check Sales Price in Sales Documents';
            ToolTip = 'Specifies if Unit Prices in Sales Documents will be checked.';
        }
        field(5407846; PostWithEmptVATBusPosGrAllowed; Boolean)
        {

            Caption = 'Posting with empty VAT Bus. Posting Gr. (Price) allowed';
            ToolTip = 'Specifies if posting with an empty VAT Business Posting Group is allowed.';
        }
        field(5407847; "Check PO Exp. Rec. Date"; Boolean)
        {

            Caption = 'Check Exp. Receipt Date in Purchase Order';
            ToolTip = 'Specifies if Expected Receipt Date is mandatory in Purchase Orders.';
        }
        field(5407848; "Check PO Order Date"; Boolean)
        {

            Caption = 'Check Order Date in Purchase Order';
            ToolTip = 'Specifies if Order Date is mandatory in Purchase Orders.';
        }
        field(5407849; "Check Purch Doc. Ret. Reason"; Boolean)
        {

            Caption = 'Check Return Reason in Purchase Documents';
            ToolTip = 'Specifies if Return Reason Code is mandatory in Purchase Documents.';
        }
        field(5407850; "Check Whse. Ship. Status"; Boolean)
        {

            Caption = 'Whse. Shipment check Status ';
            ToolTip = 'Specifies if the status in warehouse shipment must be "Released" in order to post.';
        }
        field(5407851; "Check Whse. Ship Ship. Agent"; Boolean)
        {

            Caption = 'Whse. Shipment check Shipping Agent';
            ToolTip = 'Specifies if a shipping agent code will be mandatory in a warehouse shipment.';
        }
        field(5407852; "Item Variant mandatory for BOM"; Boolean)
        {

            Caption = 'Item Variant mandatory for BOM';
        }
        field(5407853; "Allow Whse. Ship. Del. Before"; Date)
        {

            Caption = 'Allow Whse. Ship. Del. Before';
            ToolTip = 'Specifies if a document with a posting date before the defined date can be deleted.';
        }
        field(5407854; "Allow Whse. Rcpt. Del. Before"; Date)
        {

            Caption = 'Allow Whse. Rcpt. Del. Before';
            ToolTip = 'Specifies if a document with a posting date before the defined date can be deleted.';
        }
        field(5407855; "Allow Trans. Ship. Del. Before"; Date)
        {

            Caption = 'Allow Trans. Ship. Del. Before';
            ToolTip = 'Specifies if a document with a posting date before the defined date can be deleted.';
        }
        field(5407856; "Allow Trans. Rcpt. Del. Before"; Date)
        {

            Caption = 'Allow Trans. Rcpt. Del. Before';
            ToolTip = 'Specifies if a document with a posting date before the defined date can be deleted.';
        }
        field(5407857; "Allow Assembly Del. Before"; Date)
        {

            Caption = 'Allow Assembly Del. Before';
            ToolTip = 'Specifies if a document with a posting date before the defined date can be deleted.';
        }
        field(5407858; "Allow Phys. Invt. Mod. Before"; Date)
        {

            Caption = 'Allow Phys. Invt. Mod. Before';
            ToolTip = 'Specifies if a document with a posting date before the defined date can be deleted.';
        }
        field(5407859; "Allow Phys. Invt. Del. Before"; Date)
        {

            Caption = 'Allow Phys. Invt. Del. Before';
            ToolTip = 'Specifies if a document with a posting date before the defined date can be deleted.';
        }
        field(5407860; "Default Rounded Price Code"; Code[10])
        {
            Caption = 'Default Rounded Price Code';
            TableRelation = "BET FN Rounded Prices Header".Code;
            ToolTip = 'Specifies the default Default Rounded Price Code.';
        }
        #region [scancheck]
        field(5407861; "Scan Check Nos."; Code[20])
        {
            Caption = 'Scan Check Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the number-series for Scan Check.';
        }
        #endregion [scancheck]
        #region [core-data-creation]
        field(5407862; "Item Creation Purchase Price"; Enum "BET FN Item Creation Pr Lt Typ")
        {
            Caption = 'Item Creation Purchase Price List';
            ToolTip = 'Specifies which price list is used when an item is created from a purchase order.';
        }
        field(5407863; "Item Creation Sales Price"; Enum "BET FN Item Creation Pr Lt Typ")
        {
            Caption = 'Item Creation Sales Price List';
            ToolTip = 'Specifies which price list is used when an item is created from a purchase order.';
        }
        #endregion [core-data-creation]
        #region [price-management]
        field(5407864; "Price Mgt Sales Price List"; Enum "BET FN Item Creation Pr Lt Typ")
        {
            Caption = 'Price Mgt Sales Price List';
            ToolTip = 'Specifies which price list is used for new sales prices by the price management.';
        }
        field(5407865; "Use Price Notif. Entry"; Boolean)
        {
            Caption = 'Use Price Notifications';
            InitValue = true;
            ObsoleteState = Removed;
            ObsoleteReason = '#31289 - Will be removed in the future';
            ObsoleteTag = '24.0';
            ToolTip = 'Use new Price Notification Entry table and pages instead of Price Mgt. Location';
        }
        #endregion [price-management]
        #region [Adjustment for Transfer Shipment]
        field(5407866; "BET FN Aut. Adj. Reason Code"; Code[10])
        {
            Caption = 'Automatic Adjustment Reason Code';
            TableRelation = "Reason Code";
            ToolTip = 'Specifies the Reason Code for automatic adjustment effects by Transfer Shipment.';
        }
        #endregion [Adjustment for Transfer Shipment]
        field(5407867; "Sync Price for Lot Lines"; Boolean)
        {
            Caption = 'Sync Price for Lot Lines';
            ToolTip = 'Synchronizes the Direct Unit Cost, Unit Cost (LCY) and Gross Sales Profit Percentage in all Lot Lines of a Purchase Order when it is changed.';
        }
        field(5407868; "Show Lot Fields in Documents"; Boolean)
        {
            Caption = 'Show Lot Fields in Documents';
            ToolTip = 'Controls the visibility of the Lot fields in documents';
        }
        field(5407869; "Skip Size Run Grp Cons. Check"; Boolean)
        {
            Caption = 'Skip Size Run Group Consistency Check';
            ToolTip = 'Specifies whether consistency checks for size run groups are skipped.';
        }
        #region [inventory-valuation]
        field(5594080; "Inventory Valuation Nos."; Code[20])
        {
            Caption = 'Inventory Valuation Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the Inventory Valuation Nos.';
        }
        field(5594081; "Revaluation Journal Template"; Code[10])
        {
            Caption = 'Revaluation Journal Template';
            TableRelation = "Item Journal Template";
            ToolTip = 'Specifies the Revaluation Journal Template.';
        }
        field(5594082; "Gen. Bus. Posting Group Reval."; Code[20])
        {
            Caption = 'Gen. Bus. Posting Group Reval.';
            TableRelation = "Gen. Business Posting Group";
            ToolTip = 'Specifies the Gen. Bus. Posting Group Reval.';
        }
        #endregion [inventory-valuation]
        #region [purch-order-split]
        field(5594083; "Split Order Nos."; Code[20])
        {
            Caption = 'Split Order Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies a separate number-series for purchase split orders. Leave this field empty to use standard numbering of split orders (PurchaseOrderNo+1, PurchaseOrderNo+2 etc.)';
        }
        #endregion [purch-order-split]
        #region [shadow-stock]
        field(5594090; "Pos.Adj.Shadow Posting Group"; Code[20])
        {
            Caption = 'Pos.Adj.Shadow Posting Group';
            TableRelation = "Gen. Business Posting Group";
            ToolTip = 'Specifies the Pos.Adj.Shadow Posting Group.';
        }
        field(5594091; "Pos.Adj.Shadow Inv.PostingGrp"; Code[20])
        {
            Caption = 'Pos.Adj.Shadow Inv.PostingGrp';
            TableRelation = "Inventory Posting Group";
            ToolTip = 'Specifies the Pos.Adj.Shadow Inv.PostingGrp.';
        }
        field(5594092; "Neg.Adj.Shadow Posting Group"; Code[20])
        {
            Caption = 'Neg.Adj.Shadow Posting Group';
            TableRelation = "Gen. Business Posting Group";
            ToolTip = 'Specifies the Neg.Adj.Shadow Posting Group.';
        }
        field(5594093; "Neg.Adj.Shadow Inv.PostingGrp"; Code[20])
        {
            Caption = 'Neg.Adj.Shadow Inv.PostingGrp';
            TableRelation = "Inventory Posting Group";
            ToolTip = 'Specifies the Neg.Adj.Shadow Inv.PostingGrp.';
        }
        field(5594094; "Transfer Shadow Inv.PostingGrp"; Code[20])
        {
            Caption = 'Transfer Shadow Inv.PostingGrp';
            TableRelation = "Inventory Posting Group";
            ToolTip = 'Specifies the Transfer Shadow Inv.PostingGrp.';
        }
        field(5594095; "Transfer Shadow Posting Group"; Code[20])
        {
            Caption = 'Transfer Shadow Posting Group';
            TableRelation = "Gen. Business Posting Group";
            ToolTip = 'Specifies the Transfer Shadow Posting Group.';
        }
        #endregion [shadow-stock]
        #region [restacking and pullback]
        field(5594100; "Pull Back Nos."; Code[20])
        {
            Caption = 'Pullback Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the Pullback Nos.';
        }
        field(5594101; "Restacking Nos."; Code[20])
        {
            Caption = 'Restacking Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the Restacking Nos.';
        }
        field(5594102; "Rest. default Max. Qty. To-Loc"; Decimal)
        {
            Caption = 'Restacking Default Max. Qty. To-Loc';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            ToolTip = 'Specifies the Restacking Default Max. Qty. To-Loc.';
        }
        field(5594103; "Restacking Scan Nos."; Code[20])
        {
            Caption = 'Restacking Scan Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the Restacking Scan Nos.';
        }
        #endregion [restacking and pullback]
        field(5594104; "Use FN Whse. Posting CODs"; Boolean)
        {
            Caption = 'Use BE-terna Fashion Posting';
            InitValue = true;
            ObsoleteState = Pending;
            ObsoleteReason = '#39631 Pending removal - only in BETFNFeatureKeyMgt will be checked (27.6)';
            ObsoleteTag = '27.4';
            ToolTip = 'Specifies if the BE-terna Fashion posting codeunits will be used for warehouse Receipt and shipment posting.';
        }
        field(5594105; "Create Barcodes with BE-Code"; Boolean)
        {
            Caption = 'Create Barcodes with BE-Code';
            InitValue = true;
            ToolTip = 'Specifies whether Barcodes are generated with the BE-Code App.';
        }
        #region [deficiency]
        field(5594106; "Default Deficiency Account"; Code[20])
        {
            Caption = 'Default Deficiency Acount';
            TableRelation = "G/L Account" where("Direct Posting" = const(true));
            ToolTip = 'Specifies the Default Deficiency Account.';
            trigger OnValidate()
            var
                GLAccount: Record "G/L Account";
                GLAccountDoesNotExistErr: Label 'GL Account %1 does not exist.', Comment = '%1';
                GLAccountIsNotDiRectAccountErr: Label 'GL Account %1 is not a diRect account.', Comment = '%1';
            begin
                GLAccount.Reset();
                if not GLAccount.Get("Default Deficiency Account") then
                    Error(GLAccountDoesNotExistErr, "Default Deficiency Account");

                if not GLAccount."Direct Posting" then
                    Error(GLAccountIsNotDiRectAccountErr, "Default Deficiency Account");
            end;
        }
        field(5594107; "Deficiency Nos."; Code[20])
        {
            Caption = 'Deficiency Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the number-series for Deficiencies .';
        }
        field(5594108; "Deficiency Tmplt Nos."; Code[20])
        {
            Caption = 'Deficiency Tmplt. Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the number-series for Deficiency Templates.';
        }
        # endregion [deficiency]
        field(5594110; "Consignment Calculation"; Enum "BET FN Consignment Calculation")
        {
            Caption = 'Consignment Calculation';
            ToolTip = 'Specifies consignment calculation.';
        }
        field(5594111; "Advanced Consignment Handling"; Boolean)
        {
            Caption = 'Advanced Consignment Handling';
            InitValue = true;
            ObsoleteState = Removed;
            ObsoleteReason = '#31289 - Will be removed in the future.';
            ObsoleteTag = '24.0';
            ToolTip = 'Specifies if advanced consignment handling should be used.';
        }
        field(5594112; "Consignment Invoicing"; Enum "BET FN Consignment Invoicing")
        {
            Caption = 'Consignment Invoicing';
            ToolTip = 'Specifies consignment invoicing.';
        }
        field(5594113; "Suppress Commit"; Boolean)
        {
            Caption = 'Suppress Commit';
            InitValue = true;
            ToolTip = 'Specifies whether database commits should be suppressed during posting operations. When enabled, transactions are batched for better performance and to allow complete rollback in case of errors.';
        }
        field(5594114; "CsdrRets in SalesEntrsToRplnsh"; Boolean)
        {
            Caption = 'Consider Returns in Sales Entries to Replenish';
            ToolTip = 'Specifies if returns will be considered in "Sales Entries to Replenish".';
        }
        field(5594115; "Item Picture Level"; Enum "BET FN Item Picture Level")
        {
            Caption = 'Item Picture Level';
            ToolTip = 'Specifies to which table the Item images are assigned. The corresponding factbox is displayed on the documents.';
        }
        field(5594116; "Skip manual whse event test"; Boolean)
        {
            Caption = 'Skip Manual Whse.-Event Test';
            ToolTip = 'Specifies whether it should be checked whether posting should be made with the be-terna fashion codeunit.';
        }
        #region [intercompany]
        field(5594117; "IC Order Nos."; Code[20])
        {
            Caption = 'IC Transfer Order Nos.';
            TableRelation = "No. Series".Code;
            ToolTip = 'Specifies the number series used only for IC transfer orders.';
        }
        field(5594118; "IC Order Type (Sale)"; Code[10])
        {
            Caption = 'IC Transfer Order Type (Sale)';
            TableRelation = "BET FN Order Type".Code where(Type = const(Sale));
            ToolTip = 'Specifies the sales order type used only for IC transfer orders.';
        }
        field(24; "IC Order Type (Purchase)"; Code[10])
        {
            Caption = 'IC Transfer Order Type (Purchase)';
            TableRelation = "BET FN Order Type".Code where(Type = const(Purchase));
            ToolTip = 'Specifies the purchase order type used only for IC transfer orders.';
        }
        #endregion
        field(32; "Check Identcard existing"; Boolean)
        {
            Caption = 'Check Identcard existing';
            InitValue = true;
            ToolTip = 'Specifies whether it should be checked whether an Identcard exists.';
        }
        field(5594119; "Use FN Production Handling"; Boolean)
        {
            Caption = 'Use Fashion Production Handling';
            ToolTip = 'Specifies whether the Fashion Production Handling is used.';
        }
        field(5594120; "Overwrite ExtDocNo on SlsHdr"; Boolean)
        {
            Caption = 'Overwrite External Document No. on Sales Order';
            InitValue = true;
            ToolTip = 'Specifies if Warehouse Shipment posting will overwrite External Document No. on Sales Order.';
        }
        field(5594121; "Show Whse. Shpt. Crt. in SO"; Enum "BET FN SO Whse Shpt Action Vis")
        {
            Caption = 'Show Warehouse Shipment Creation in Sales Order';
            InitValue = All;
            ToolTip = 'Specifies which warehouse-shipment creation actions are visible on Sales Order and Sales Order List pages.';
        }
        field(37; "Advanced Invt Inf with Lots"; Boolean)
        {
            Caption = 'Advanced Inventory Information with Lots';
            ToolTip = 'Specifies if Lot Nos. will be shown in the Advanced Inventory Information.';
        }
        field(38; "Over-Receipt Percent Handling"; Enum "BET FN Over-Receipt Check Type")
        {
            Caption = 'Over-Receipt Percent Handling';
            ToolTip = 'Specifies the value of the Over-Receipt Percent Handling field.';
            trigger OnValidate()
            begin
                if Rec."Over-Receipt Percent Handling" <> xRec."Over-Receipt Percent Handling" then
                    Clear(Rec."Max. Over-Receipt %");
            end;
        }
        field(39; "Max. Over-Receipt %"; Decimal)
        {
            Caption = 'Maximum Over-Receipt %';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            ToolTip = 'Specifies the value of the Maximum Over-Receipt % field.';
            trigger OnValidate()
            begin
                if Rec."Max. Over-Receipt %" <> 0 then
                    Rec.TestField("Over-Receipt Percent Handling", Rec."Over-Receipt Percent Handling"::Limited);
            end;
        }
        field(60; "Allow O.-Rec. without Wh. Rec."; Boolean)
        {
            Caption = 'Allow Over-Receipt without Whse. Rec.';
            ToolTip = 'Specifies the value of the Allow Over-Receipt without Whse. Rec. field.';
        }
        field(64; "Under-Rec. Cancel Reason Code"; Code[10])
        {
            Caption = 'Under-Receipt Cancel Reason Code';
            TableRelation = "BET FN Cancel Reason".Code;
            ToolTip = 'Specifies the value of the Under-Receipt Cancel Reason Code field.';
        }

        #region [inventory-matrix]
        field(150; "Use former Matrix Calculation"; Boolean)
        {
            Caption = 'Use former Matrix Calculation';
            ToolTip = 'If set, the former matrix calculation will be used instead of the current calculation.';
            ObsoleteState = Pending;
            ObsoleteReason = '#35781 Pending removal - Field will be removed. (30.0)';
            ObsoleteTag = '28.0';
        }
        #endregion

        field(151; "Create Item f. Vendor Item No."; Boolean)
        {
            Caption = 'Create Item from Vendor Item No.';
            ToolTip = 'If set, you can create a new item from the purchase line after specifying the Vendor Item No. ';
        }
        #region [consignment]
        field(156; "Consignment Cleanup Type"; Enum "BET FN Cons. Cleanup Type")
        {
            Caption = 'Consignment Cleanup Type';
            ToolTip = 'Specifies the Consignment Cleanup Type.';

            trigger OnValidate()
            begin
                if Rec."Consignment Cleanup Type" <> xRec."Consignment Cleanup Type" then begin
                    Clear(Rec."Cons. Cleanup G/L Account No.");
                    Clear(Rec."Cons. Cleanup Paym. Meth. Code");
                end;
            end;
        }

        field(153; "Cons. Cleanup G/L Account No."; Code[20])
        {
            Caption = 'Consignment Cleanup G/L Account No.';
            ToolTip = 'Specifies the G/L Account No. to use for consignment cleanup.';
            TableRelation = "G/L Account"."No." where("Direct Posting" = const(true));

            trigger OnValidate()
            begin
                if Rec."Cons. Cleanup G/L Account No." <> '' then begin
                    Rec.TestField("Consignment Cleanup Type", Rec."Consignment Cleanup Type"::"G/L Account Application");
                    Clear(Rec."Cons. Cleanup Paym. Meth. Code");
                end;
            end;
        }

        field(154; "Cons. Cleanup Paym. Meth. Code"; Code[10])
        {
            Caption = 'Consignment Cleanup Payment Method Code';
            ToolTip = 'Specifies the Payment Method Code to use for consignment cleanup.';
            TableRelation = "Payment Method".Code;

            trigger OnValidate()
            begin
                if Rec."Cons. Cleanup Paym. Meth. Code" <> '' then begin
                    Rec.TestField("Consignment Cleanup Type", Rec."Consignment Cleanup Type"::"Payment Method Application");
                    Clear(Rec."Cons. Cleanup G/L Account No.");
                end;
            end;
        }

        field(155; "Post Cons. Cleanup Documents"; Boolean)
        {
            Caption = 'Post Consignment Cleanup Documents';
            ToolTip = 'Specifies whether the consignment cleanup documents should be posted.';
        }
        #endregion [consignment]
        field(152; "No Cr.Memo Creat. for Ret.Rec."; Boolean)
        {
            Caption = 'No Credit Memo Creation for Return Receipt';
            ToolTip = 'Specifies if a Credit Memo will be created for Return Receipts.';
        }
        field(52; "Check Purch Direct Unit Cost"; Boolean)
        {
            Caption = 'Check Direct Unit Cost in Purchase Documents';
            ToolTip = 'Specifies if the Direct Unit Costs in Purchase Documents will be checked.';
        }
        field(53; "Skip Ret. Order for Vendor PB"; Boolean)
        {
            Caption = 'Skip Return Order for Vendor Pull Back';
            ToolTip = 'Specifies whether the system should skip opening the Return Order and directly create the Scan Document when performing a Vendor Pull Back.';
        }
        field(43; "Skip Whse. Ship. Credit Limit"; Boolean)
        {
            Caption = 'Skip Warehouse Shipment Credit Limit';
            ToolTip = 'Specifies if the Credit Limit will be skipped in Warehouse Shipments.';
        }
        field(51; "Overdue Tolerance Days"; Integer)
        {
            Caption = 'Overdue Tolerance Days';
            ToolTip = 'Specifies the number of days for overdue tolerance.';
        }
        field(54; "Enable Sales Bonus"; Boolean)
        {
            Caption = 'Enable Sales Bonus';
            ToolTip = 'Specifies whether the Sales Bonus feature is enabled. Search priority: 1. Item (most specific), 2. Brand+Subtype, 3. Brand, 4. Vendor+Subtype, 5. Vendor, 6. Sales Person+Subtype, 7. Sales Person.';
        }
        field(55; "Def. Inv. Correction Location"; Code[10])
        {
            Caption = 'Default Invoice Correction Location';
            ToolTip = 'Specifies the default location that should be used for invoice corrections.';
            TableRelation = "Location".Code;
        }
        field(56; "Def. Return Reason Inv. Corr."; Code[10])
        {
            Caption = 'Default Return Reason for Invoice Corrections';
            ToolTip = 'Specifies the default Return Reason Code that should be used for invoice corrections.';
            TableRelation = "Return Reason".Code;
        }
        field(57; "Disable Inv. Corr. with Orders"; Boolean)
        {
            Caption = 'Disable Invoice Correction with Orders';
            ToolTip = 'Specifies whether invoice corrections will be done with BC standard functionality to reset orders or if only the posted invoices will be corrected.';
        }
        field(58; "Disable Cr. Memo with Orders"; Boolean)
        {
            Caption = 'Disable Credit Memo with Orders';
            ToolTip = 'Specifies whether return postings with credit memos will be done with BC standard functionality to reset orders or the update will be skipped.';
        }
        field(157; "Focus Scanned Line"; Boolean)
        {
            Caption = 'Focus Scanned Line';
            ToolTip = 'Specifies whether document lines show the line affected by a barcode scan instead of the last line.';
        }
    }

    keys
    {
        key(Key1; "Key")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
    var
        BETFNFashionDimensionMgt: Codeunit "BET FN Fashion Dimension Mgt.";

    trigger OnDelete()
    var
        YouCannotDeleteErr: Label 'You cannot delete %1.', Comment = '%1: Fashion Setup';
    begin
        Error(YouCannotDeleteErr, TableCaption());
    end;

    var
        XMustNotBeLikeYErr: Label '%1 must not be like %2.', Comment = '%1, %2';

    /// <summary>
    /// IsTestDatabase.
    /// </summary>
    /// <param name="ShowErrorIfDatabasIsNoTestDatabase">Boolean.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure IsTestDatabase(ShowErrorIfDatabasIsNoTestDatabase: Boolean): Boolean
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Reset();
        if not BETFNFashionSetup.FindFirst() then
            exit(false);

        if ShowErrorIfDatabasIsNoTestDatabase then
            BETFNFashionSetup.TestField("Test Database", true);

        exit(BETFNFashionSetup."Test Database");
    end;
}

