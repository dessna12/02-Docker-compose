import 'dotenv/config';
import express from 'express';
import cors from 'cors';
import jokeRoute from './routes/jokeRoute.js';

const app = express();
app.use(cors());
app.use(express.json());
app.use(jokeRoute);

app.listen(3000, () => console.log('Server running on port 3000'));
