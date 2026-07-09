tableextension 50111 BinContentTableExt extends "Bin Content"
{
    fields
    {
        field(50110; "Aftersales BOM"; Boolean)
        {
            Caption = 'Aftersales BOM';
            FieldClass = FlowField;
            CalcFormula = lookup(Item."Aftersales BOM" where("No." = field("Item No.")));
            Editable = false;
        }
    }
}
