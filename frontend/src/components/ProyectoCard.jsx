// src/components/ProyectoCard.jsx (CORRECCIÓN FINAL)

import React from 'react';
import { Card, Button } from 'react-bootstrap';
import { Link } from 'react-router-dom'; 
import { useAuth } from '../context/AuthContext'; 
import fixEncoding from '../utils/fixEncoding';

const ProyectoCard = ({ proyecto }) => {
    const { user } = useAuth();
    
    // Helper para convertir el nivel (número) en texto
    const getNivel = (nivel) => {
        if (nivel === 1) return 'Básica';
        if (nivel === 2) return 'Intermedia';
        if (nivel === 3) return 'Avanzada';
        return 'Desconocida';
    };

    const disponible = proyecto.disponibleParaPatrocinio;
    const buttonText = 'Ver Detalles';
    const buttonVariant = 'success';


    // Determine image URL: try multiple candidates in priority order.
    // 1) proyecto-<id>.(png|jpg|svg)
    // 2) name-based images (png/jpg/svg)
    // 3) placeholder
    const name = (proyecto.nombre || '').toLowerCase();
    const idBase = `/images/proyecto-${proyecto.id}`;
    const idCandidates = [
        `${idBase}.png`,
        `${idBase}.jpg`,
        `${idBase}.svg`
    ];

    const nameCandidates = [];
    if (name.includes('alphakids')) nameCandidates.push('/images/alphakids.png', '/images/alphakids.jpg', '/images/alphakids.svg');
    else if (name.includes('campus virtual') || name.includes('tecsup xr')) nameCandidates.push('/images/campus-3d.png','/images/campus-3d.jpg','/images/campus-3d.svg');
    else if (name.includes('parkingtec')) nameCandidates.push('/images/parkingtec.png','/images/parkingtec.jpg','/images/parkingtec.svg');
    else if (name.includes('airguard') || name.includes('airguardnet')) nameCandidates.push('/images/airguarnet.png','/images/airguarnet.jpg','/images/airguarnet.svg');
    else if (name.includes('yape')) nameCandidates.push('/images/yape.png','/images/yape.jpg','/images/yape.svg');
    else if (name.includes('tecsup')) nameCandidates.push('/images/tecsup.png','/images/tecsup.jpg','/images/tecsup.svg');

    const placeholder = '/images/placeholder.png';

    // Merge candidate lists: idCandidates first, then nameCandidates, then placeholder
    const candidates = [...idCandidates, ...nameCandidates, placeholder];

    // use centralized fixEncoding helper imported above

    return (
        <Card className="h-100 shadow-sm" style={{ width: '18rem', margin: '15px' }}>
            {/** Image served from public/images/{imageName} */}
            <div style={{height: '140px', overflow: 'hidden', background: '#f8f9fa'}}>
                <img
                    src={candidates[0]}
                    alt={fixEncoding(proyecto.nombre)}
                    style={{width: '100%', objectFit: 'cover'}}
                    onError={(e) => {
                        // iterate to next candidate on error
                        const current = e.target.src;
                        const idx = candidates.findIndex(c => current.endsWith(c));
                        const nextIdx = idx >= 0 ? idx + 1 : 1;
                        if (nextIdx < candidates.length) {
                            e.target.src = candidates[nextIdx];
                        } else {
                            e.target.src = placeholder;
                        }
                    }}
                />
            </div>
            <Card.Body>
                <Card.Title className="fw-bold">{fixEncoding(proyecto.nombre)}</Card.Title>
                
                <Card.Text className="text-muted small">
                    {fixEncoding(proyecto.descripcionCorta)}
                </Card.Text>

                <div className="mb-3">
                    <p className="mb-1"><strong>Disponibilidad:</strong> <span className={disponible ? 'text-success' : 'text-warning'}>{disponible ? 'Abierto' : 'Contactado'}</span></p>
                    <p className="mb-0"><strong>Complejidad:</strong> {getNivel(proyecto.complejidadNivel)}</p>
                </div>
                
                <div className="d-grid gap-2 mt-3">
                    <Button 
                        as={Link} 
                        to={`/proyecto/${proyecto.id}`} 
                        variant={buttonVariant} 
                    >
                        {buttonText}
                    </Button>
                </div>
            </Card.Body>
        </Card>
    );
};

export default ProyectoCard;