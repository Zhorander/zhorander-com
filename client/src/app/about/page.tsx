import { Card, Image } from "@nextui-org/react";

export default function AboutPage() {
    return (
        <section className="px-4">
            <div className="text-center text-4xl py-2">
                <h1 className="font-display">Elias Flores</h1>
            </div>
            <div className="text-center flex flex-col items-center py-4 gap-8">
                <div className="flex lg:flex-row sm:flex-col gap-4 text-xl">
                    <Image alt="spirit lake" src="/spirit_lake.jpg" className="" />
                    <Card className="bg-slate-400/50 gap-2">
                        <section className="text-xl px-2 py-4">
                            <h1 className="font-title"><strong>About Me</strong></h1>
                            <p className="font-display py-4">
                                My name is Elias Flores and
                                I currently live in Albuquerque, New Mexico, while working for ICASA. I enjoy learning about history,
                                going backpacking, going hiking, and learning languages and their etymology.
                            </p>
                            <p className="font-display">
                                I am conversational in Russian, and am currently learning German and Old English. Some day I hope to learn Spanish, too.
                            </p>
                        </section>
                    </Card>
                </div>
                <div className="flex lg:flex-row sm:flex-col gap-4 text-xl">
                    <Card className="bg-slate-400/50 gap-2">
                        <section className="text-xl px-2 py-4">
                            <h1 className="font-title"><strong>Experience</strong></h1>
                            <p className="font-display py-4">
                                I studied Computer Science at the New Mexico Institute of Mining and Technology
                                and graduated with a Bachelor of Science degree.
                            </p>
                            <p className="font-display">
                                I currently work at the Instiute for Complex Additive Systems Analysis as a Research Scientist.
                                My current work experience includes data science, dashboarding, Java & Python software development,
                                front-end development in React and Typescript, and Kubernetes & Helm.
                            </p>
                        </section>
                    </Card>
                    <Image
                        alt="VLA"
                        src="/vla.jpg"
                    />
                </div>
            </div>
        </section>
    );
}