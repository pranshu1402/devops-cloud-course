/* 
{
  "name": "e-commercestore",
  "version": "1.0.0",
  "description": "A full-stack MERN e-commerce application built with microservices architecture, featuring 4 separate Node.js backend services and a React frontend.",
  "main": "index.js",
  "scripts": {
    "test": "echo \"Error: no test specified\" && exit 1",
    "dev": "concurrently \"npm run dev:user\" \"npm run dev:product\" \"npm run dev:cart\" \"npm run dev:order\" \"npm run dev:frontend\"",
    "dev:user": "cd backend/user-service && npm run dev",
    "dev:product": "cd backend/product-service && npm run dev",
    "dev:cart": "cd backend/cart-service && npm run dev",
    "dev:order": "cd backend/order-service && npm run dev",
    "dev:frontend": "cd frontend && npm start"
  },
  "devDependencies": {
    "concurrently": "^8.2.2"
  },
  "author": "",
  "license": "ISC"
}
*/

// module.exports = {
//   apps: [
//     {
//       name: "user-service",
//       script: "npm",
//       args: "start",
//       cwd: "./backend/user-service",
//       env_file: "./backend/user-service/.env"
//     },
//     {
//       name: "product-service",
//       script: "npm",
//       args: "start",
//       cwd: "./backend/product-service",
//       env_file: "./backend/product-service/.env"
//     },
//     {
//       name: "cart-service",
//       script: "npm",
//       args: "start",
//       cwd: "./backend/cart-service",
//       env_file: "./backend/cart-service/.env"
//     },
//     {
//       name: "order-service",
//       script: "npm",
//       args: "start",
//       cwd: "./backend/order-service",
//       env_file: "./backend/order-service/.env"
//     },
//     {
//       name: "frontend",
//       script: "npm",
//       args: "start",
//       cwd: "./frontend",
//       env_file: "./frontend/.env"
//     }
//   ]
// };

module.exports = {
    apps: [
      {
        name: "user-service",
        script: "node server.js",
        cwd: "./backend/user-service",
        env_file: "./backend/user-service/.env"
      },
      {
        name: "product-service",
        script: "node server.js",
        cwd: "./backend/product-service",
        env_file: "./backend/product-service/.env"
      },
      {
        name: "cart-service",
        script: "node server.js",
        cwd: "./backend/cart-service",
        env_file: "./backend/cart-service/.env"
      },
      {
        name: "order-service",
        script: "node server.js",
        cwd: "./backend/order-service",
        env_file: "./backend/order-service/.env"
      },
      {
        name: "frontend",
        script: "npm",
        args: "run start",
        cwd: "./frontend",
        env_file: "./frontend/.env"
      }
    ]
  };