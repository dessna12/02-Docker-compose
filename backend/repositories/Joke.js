// models/Joke.js
import { db } from '../config/db.js';

export const Joke = {
  async findAll() {
    const [rows, fields] = await db.query('SELECT * FROM jokes');
    console.log(rows);
    return rows;
  },

  async findById(id) {
    const [rows, fields] = await db.query('SELECT * FROM jokes WHERE id = $1', [id]);
    return rows[0];
  },

  async create(joke) {
    const { content } = joke;
    const [rows, fields] = await db.query('INSERT INTO jokes (content) VALUES ($1) RETURNING *', [content]);
    return rows[0];
  },

  async delete(id) {
    await db.query('DELETE FROM jokes WHERE id = $1', [id]);
    return true;
  }
};
