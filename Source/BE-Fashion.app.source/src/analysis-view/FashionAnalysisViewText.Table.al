table 5079341 "Fashion Analysis View Text"
{
    Caption = 'Item Analysis View Text';

    fields
    {
        field(2; "Item Analysis View Code"; Code[40])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Analysis View Code';

            trigger OnValidate()
            begin
                ItemAnalysisViewEntry_GT.Reset();
                if ItemAnalysisViewEntry_GT.Count() > 0 then
                    Error(PostingsExistErr);
            end;
        }
        field(3; "Value Entry Fieldnumber"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Value Entry Fieldnumber';
            TableRelation = Field."No." WHERE(TableNo = CONST(5802),
                                               Type = CONST(Decimal),
                                               Class = CONST(Normal));

            trigger OnLookup()
            begin
                Field_GT.SetRange(TableNo, 5802);
                Field_GT.SetRange(Class, Field_GT.Class::Normal);
                Field_GT.SetRange(Type, Field_GT.Type::Decimal);
                if Page.RunModal(Page::"Assigned Washing Labels", Field_GT) = Action::LookupOK then
                    "Value Entry Fieldnumber" := Field_GT."No.";
            end;

            trigger OnValidate()
            begin
                ItemAnalysisViewEntry_GT.Reset();
                if ItemAnalysisViewEntry_GT.Count() > 0 then
                    Error(PostingsExistErr);
            end;
        }
        field(4; "Item Ledger Entry Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Item Ledger Entry Type';
            OptionCaption = 'Purchase,Sale,Positive Adjmt.,Negative Adjmt.,Transfer,Consumption,Output, ';
            OptionMembers = Purchase,Sale,"Positive Adjmt.","Negative Adjmt.",Transfer,Consumption,Output," ";

            trigger OnValidate()
            begin
                ItemAnalysisViewEntry_GT.Reset();
                if ItemAnalysisViewEntry_GT.Count() > 0 then
                    Error(PostingsExistErr);
            end;
        }
        field(5; Amount; Decimal)
        {

            CalcFormula = Sum ("Fashion Analysis View Entry".Amount WHERE("Item Entry Type" = FIELD("Item Analysis View Code"),
                                                                          "Posting Date" = FIELD(TabDatefilter),
                                                                          "Dimension 1 Value Code" = FIELD("Dimension 1 Value Filter"),
                                                                          "Dimension 2 Value Code" = FIELD("Dimension 2 Value Filter"),
                                                                          "Dimension 3 Value Code" = FIELD("Dimension 3 Value Filter"),
                                                                          "Dimension 4 Value Code" = FIELD("Dimension 4 Value Filter"),
                                                                          "Analysis View Code" = FIELD("Analysis View Filter")));
            Caption = 'Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(6; TabDatefilter; Date)
        {

            Caption = 'TabDatefilter';
            FieldClass = FlowFilter;
        }
        field(10; "Dimension 1 Value Filter"; Code[20])
        {

            Caption = 'Dimension 1 Value Filter';
            FieldClass = FlowFilter;
        }
        field(11; "Dimension 2 Value Filter"; Code[20])
        {

            Caption = 'Dimension 2 Value Filter';
            FieldClass = FlowFilter;
        }
        field(12; "Dimension 3 Value Filter"; Code[20])
        {

            Caption = 'Dimension 3 Value Filter';
            FieldClass = FlowFilter;
        }
        field(13; "Dimension 4 Value Filter"; Code[20])
        {

            Caption = 'Dimension 4 Value Filter';
            FieldClass = FlowFilter;
        }
        field(14; "Analysis View Filter"; Code[20])
        {

            Caption = 'Analysis View Filter';
            FieldClass = FlowFilter;
        }
        field(15; Vorjahresvergleichswert; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Compare Last Year Value';

            trigger OnValidate()
            begin
                ItemAnalysisViewEntry_GT.Reset();
                if ItemAnalysisViewEntry_GT.Count() > 0 then
                    Error(PostingsExistErr);
            end;
        }
    }

    keys
    {
        key(Key1; "Item Analysis View Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        Field_GT: Record "Field";
        ItemAnalysisViewEntry_GT: Record "Fashion Analysis View Entry";
        PostingsExistErr: Label 'There are Postings. You can not change this entry.';
}

