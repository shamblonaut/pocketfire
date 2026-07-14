const validatePassword = async (req, res, next) => {
  const password = req.header("Admin-Password");
  if (!password || password !== process.env.ADMIN_PASSWORD) {
    return res.sendStatus(401);
  }

  next();
};

export default validatePassword;
