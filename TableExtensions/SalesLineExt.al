tableextension 50200 SalesLineExt extends "Sales Line"
{
    fields
    {
        field(50100; "Blocked"; Boolean)
        {
            Caption = 'Locked', Comment = 'FRA="Verrouillé"';
        }

    }

    trigger OnAfterInsert()
    var
        EcoMgt: Codeunit "EcoParticipation Mgt";
        SalesHeader: Record "Sales Header";
    begin
        SalesHeader.Get(Rec."Document Type", Rec."Document No.");
        EcoMgt.UpdateTotalEcoParticipation(SalesHeader);
    end;

    trigger OnAfterDelete()
    var
        EcoMgt: Codeunit "EcoParticipation Mgt";
        SalesHeader: Record "Sales Header";
    begin
        SalesHeader.Get(Rec."Document Type", Rec."Document No.");
        EcoMgt.UpdateTotalEcoParticipation(SalesHeader);
    end;

    trigger OnBeforeModify()
    begin
        if Rec.Blocked then
            Error('Cette ligne d’éco-participation est verrouillée et ne peut pas être modifiée manuellement.');
    end;
}
