import * as dmUtils from "./dm-utils";
declare var DM_PROPERTIES: any;

/*
 * title : "root",
 * inputType : "JSON",
 */
interface Root {
    userId: number;
    id: number;
    title: string;
    body: string;
}

/*
* title : "root",
* outputType : "JSON",
*/
interface OutputRoot {
    summary: string
}



/**
 * functionName : map_S_root_S_root
 * inputVariable : inputroot
*/
export function mapFunction(input: Root): OutputRoot {
    return {
        summary: input.title + " - " + input.body
    }
}

