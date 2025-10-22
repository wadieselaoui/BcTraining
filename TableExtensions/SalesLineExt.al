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
        EcoMgt.RemoveEcoParticipationLines(Rec);
    end;

    trigger OnBeforeModify()
    begin
        if Rec.Blocked then
            Error(Lbl001);
    end;

    Var
        Lbl001: label 'This eco-participation line is locked and cannot be modified manually.';
}
