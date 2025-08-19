// routes/jokeRoute.js
import express from 'express';
import {
  getAllJokes,
  getJokeById,
  createJoke,
  deleteJoke
} from '../controllers/jokeController.js';

const router = express.Router();

// Récupérer toutes les blagues
router.get('/jokes', getAllJokes);

// Récupérer une blague par id
router.get('/jokes/:id', getJokeById);

// Créer une nouvelle blague
router.post('/jokes', createJoke);

// Supprimer une blague
router.delete('/jokes/:id', deleteJoke);

export default router;
