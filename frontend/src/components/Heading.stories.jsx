import React from 'react';
import { Heading } from './Heading';

export default {
  title: 'Components/Heading',
  component: Heading,
};

export const Default = () => <Heading label="Welcome back" />;

export const Large = () => <Heading label="Your dashboard" />;
